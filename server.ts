import 'dotenv/config';
import crypto from 'node:crypto';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import Busboy from 'busboy';
import express from 'express';
import type { Request, Response, NextFunction } from 'express';
import { S3Client, PutObjectCommand, DeleteObjectCommand } from '@aws-sdk/client-s3';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const PORT = Number(process.env.PORT || 3000);
const MAX_PDF_BYTES = 10 * 1024 * 1024;
const SUPABASE_URL = (process.env.SUPABASE_URL || 'https://lcwfstjcjlqdbdldduvp.supabase.co').replace(/\/+$/, '');
const SUPABASE_PUBLISHABLE_KEY =
  process.env.SUPABASE_ANON_KEY ||
  process.env.SUPABASE_PUBLISHABLE_KEY ||
  'sb_publishable_Z4p8qkj78XwTLPmuLsRL4A_zToITsqE';

interface R2Config {
  accessKeyId: string;
  secretAccessKey: string;
  endpoint: string;
  bucketName: string;
  publicUrl: string;
}

function getR2Config(): R2Config {
  const accessKeyId = (process.env.R2_ACCESS_KEY_ID || '').trim();
  const secretAccessKey = (process.env.R2_SECRET_ACCESS_KEY || '').trim();
  const endpoint = (process.env.R2_ENDPOINT || '').trim();
  const bucketName = (process.env.R2_BUCKET_NAME || '').trim();
  const publicUrl = (process.env.R2_PUBLIC_URL || '').trim().replace(/\/+$/, '');

  const missing: string[] = [];
  if (!accessKeyId) missing.push('R2_ACCESS_KEY_ID');
  if (!secretAccessKey) missing.push('R2_SECRET_ACCESS_KEY');
  if (!endpoint) missing.push('R2_ENDPOINT');
  if (!bucketName) missing.push('R2_BUCKET_NAME');
  if (!publicUrl) missing.push('R2_PUBLIC_URL');

  if (missing.length > 0) {
    throw new Error(`Missing Cloudflare R2 environment variables: ${missing.join(', ')}`);
  }

  for (const [name, raw] of [
    ['R2_ENDPOINT', endpoint],
    ['R2_PUBLIC_URL', publicUrl],
  ] as const) {
    let parsed: URL;
    try {
      parsed = new URL(raw);
    } catch {
      throw new Error(`${name} must be a valid URL.`);
    }
    if (parsed.protocol !== 'https:' && parsed.protocol !== 'http:') {
      throw new Error(`${name} must use http:// or https://.`);
    }
  }

  return { accessKeyId, secretAccessKey, endpoint, bucketName, publicUrl };
}

function createR2Client(cfg: R2Config): S3Client {
  return new S3Client({
    region: 'auto',
    endpoint: cfg.endpoint,
    credentials: {
      accessKeyId: cfg.accessKeyId,
      secretAccessKey: cfg.secretAccessKey,
    },
  });
}

async function requireAdmin(req: Request, res: Response, next: NextFunction): Promise<void> {
  const authHeader = req.headers.authorization || '';
  const match = authHeader.match(/^Bearer\s+(.+)$/i);
  const token = match ? match[1].trim() : '';
  if (!token) {
    res.status(401).json({ error: 'Authentication required.' });
    return;
  }

  try {
    const userResp = await fetch(`${SUPABASE_URL}/auth/v1/user`, {
      headers: {
        apikey: SUPABASE_PUBLISHABLE_KEY,
        Authorization: `Bearer ${token}`,
      },
    });
    if (!userResp.ok) {
      res.status(401).json({ error: 'Invalid or expired session.' });
      return;
    }
    const user = (await userResp.json()) as { id?: string };
    if (!user || typeof user.id !== 'string' || !user.id) {
      res.status(401).json({ error: 'Invalid user session.' });
      return;
    }

    const adminResp = await fetch(
      `${SUPABASE_URL}/rest/v1/admins?user_id=eq.${encodeURIComponent(user.id)}&select=user_id`,
      {
        headers: {
          apikey: SUPABASE_PUBLISHABLE_KEY,
          Authorization: `Bearer ${token}`,
        },
      }
    );
    if (!adminResp.ok) {
      res.status(403).json({ error: 'Admin verification failed.' });
      return;
    }
    const admins = (await adminResp.json()) as Array<{ user_id?: string }>;
    if (!Array.isArray(admins) || admins.length === 0 || admins[0].user_id !== user.id) {
      res.status(403).json({ error: 'Admin access required.' });
      return;
    }

    res.locals.adminUserId = user.id;
    next();
  } catch {
    res.status(502).json({ error: 'Could not verify admin session.' });
  }
}

function buildSafePdfKey(rawOriginalName: unknown): string {
  let nameStr = typeof rawOriginalName === 'string' ? rawOriginalName : '';
  try {
    nameStr = decodeURIComponent(nameStr);
  } catch {
    // Keep raw string if malformed URI sequence
  }
  const baseName = path.basename(nameStr).replace(/\.pdf$/i, '');
  const safeStem = baseName
    .replace(/[^a-zA-Z0-9_-]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 40);
  const rand = crypto.randomBytes(6).toString('hex');
  const filePart = safeStem ? `${Date.now()}-${rand}-${safeStem}.pdf` : `${Date.now()}-${rand}.pdf`;
  return `exam-pdfs/${filePart}`;
}

function extractSafeR2Key(rawKey: unknown, rawUrl: unknown, publicBase: string): string | null {
  let candidate = '';
  if (typeof rawKey === 'string' && rawKey.trim()) {
    candidate = rawKey.trim().replace(/^\/+/, '');
  } else if (typeof rawUrl === 'string' && rawUrl.trim()) {
    const trimmed = rawUrl.trim();
    if (!trimmed.startsWith(`${publicBase}/`)) {
      return null;
    }
    candidate = trimmed.slice(publicBase.length + 1).split('?')[0].split('#')[0];
  }
  if (!candidate || candidate.includes('..')) return null;
  if (!/^exam-pdfs\/[a-zA-Z0-9._-]+$/.test(candidate)) return null;
  return candidate;
}

function parseMultipartPdf(req: Request): Promise<{ buffer: Buffer; filename: string }> {
  return new Promise((resolve, reject) => {
    const busboy = Busboy({
      headers: req.headers,
      limits: {
        fileSize: MAX_PDF_BYTES,
        files: 1,
      },
    });

    const chunks: Buffer[] = [];
    let filename = 'exam.pdf';
    let foundFile = false;
    let truncated = false;

    busboy.on('file', (fieldname, fileStream, info) => {
      if (fieldname !== 'file' || foundFile) {
        fileStream.resume();
        return;
      }
      foundFile = true;
      if (info && typeof info.filename === 'string' && info.filename) {
        filename = info.filename;
      }
      fileStream.on('data', (chunk: Buffer) => {
        chunks.push(chunk);
      });
      fileStream.on('limit', () => {
        truncated = true;
      });
    });

    busboy.on('error', (err) => reject(err));
    busboy.on('finish', () => {
      if (truncated) {
        reject(Object.assign(new Error('PDF exceeds the 10 MB limit.'), { status: 413 }));
        return;
      }
      if (!foundFile) {
        reject(Object.assign(new Error('No PDF file found in multipart form field "file".'), { status: 400 }));
        return;
      }
      resolve({ buffer: Buffer.concat(chunks), filename });
    });

    req.pipe(busboy);
  });
}

async function startServer(): Promise<void> {
  const app = express();
  app.disable('x-powered-by');

  const rawPdfParser = express.raw({ type: 'application/pdf', limit: '11mb' });

  app.post('/api/r2/upload', requireAdmin, async (req: Request, res: Response) => {
    try {
      const contentType = String(req.headers['content-type'] || '').toLowerCase();
      let pdfBuffer: Buffer;
      let originalName: unknown = req.headers['x-file-name'];

      if (contentType.includes('multipart/form-data')) {
        const parsed = await parseMultipartPdf(req);
        pdfBuffer = parsed.buffer;
        originalName = parsed.filename || originalName;
      } else if (contentType.includes('application/pdf')) {
        await new Promise<void>((resolve, reject) => {
          rawPdfParser(req, res, (err) => (err ? reject(err) : resolve()));
        });
        if (!Buffer.isBuffer(req.body)) {
          res.status(400).json({ error: 'Uploaded file is not a valid PDF.' });
          return;
        }
        pdfBuffer = req.body;
      } else {
        res.status(415).json({ error: 'Unsupported Content-Type. Expected multipart/form-data or application/pdf.' });
        return;
      }

      if (pdfBuffer.length < 100) {
        res.status(400).json({ error: 'Uploaded file is not a valid PDF.' });
        return;
      }
      if (pdfBuffer.length > MAX_PDF_BYTES) {
        res.status(413).json({ error: 'PDF exceeds the 10 MB limit.' });
        return;
      }
      if (pdfBuffer.subarray(0, 5).toString('ascii') !== '%PDF-') {
        res.status(400).json({ error: 'File header is not a valid PDF.' });
        return;
      }

      const cfg = getR2Config();
      const s3 = createR2Client(cfg);
      const fileName = buildSafePdfKey(originalName);

      await s3.send(
        new PutObjectCommand({
          Bucket: cfg.bucketName,
          Key: fileName,
          Body: pdfBuffer,
          ContentType: 'application/pdf',
          CacheControl: 'public, max-age=31536000, immutable',
        })
      );

      const publicUrl = `${cfg.publicUrl}/${fileName}`;
      res.json({
        publicUrl,
        key: fileName,
        size: pdfBuffer.length,
      });
    } catch (err) {
      const status = typeof (err as { status?: unknown })?.status === 'number' ? (err as { status: number }).status : 500;
      const message = err instanceof Error ? err.message : 'Cloudflare R2 upload failed.';
      res.status(status).json({ error: message });
    }
  });

  app.delete(
    '/api/r2/object',
    requireAdmin,
    express.json({ limit: '16kb' }),
    async (req: Request, res: Response) => {
      try {
        const cfg = getR2Config();
        const payload = (req.body && typeof req.body === 'object' ? req.body : {}) as {
          key?: unknown;
          url?: unknown;
        };
        const key = extractSafeR2Key(payload.key, payload.url, cfg.publicUrl);
        if (!key) {
          res.status(400).json({ error: 'No matching R2 exam PDF key provided.' });
          return;
        }

        const s3 = createR2Client(cfg);
        await s3.send(
          new DeleteObjectCommand({
            Bucket: cfg.bucketName,
            Key: key,
          })
        );
        res.json({ ok: true });
      } catch (err) {
        const message = err instanceof Error ? err.message : 'Cloudflare R2 delete failed.';
        res.status(500).json({ error: message });
      }
    }
  );

  if (process.env.NODE_ENV === 'production') {
    const distDir = path.resolve(__dirname, 'dist');
    app.use(express.static(distDir));
  } else {
    const { createServer } = await import('vite');
    const vite = await createServer({
      server: { middlewareMode: true },
      appType: 'mpa',
    });
    app.use(vite.middlewares);
  }

  app.listen(PORT, '0.0.0.0', () => {
    console.log(`Server listening on http://0.0.0.0:${PORT}`);
  });
}

startServer().catch((err) => {
  console.error('Failed to start server:', err);
  process.exit(1);
});
