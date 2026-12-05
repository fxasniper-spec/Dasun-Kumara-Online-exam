-- ============================================================================
-- DUMMY TEST SEED FOR RANKING SYSTEM (3 INSTITUTES, 30 STUDENTS)
-- Safe for testing: uses 'TEST-' prefixed IDs so you can delete them cleanly.
-- Run AFTER running ranking-system.sql in Supabase Dashboard -> SQL Editor.
-- ============================================================================

-- 1. Ensure 2028 A/L exam year exists
INSERT INTO public.exam_years (year, label, is_active)
VALUES (2028, '2028 A/L', true)
ON CONFLICT (year) DO NOTHING;

-- 2. Insert 30 dummy students across 3 institutes & 3 districts (Sinhala + English names)
INSERT INTO public.students (id, auth_id, name, email, phone, batch, status, institute, district)
VALUES
  ('TEST-STU-01', NULL, 'කවිඳු පෙරේරා (Kavindu Perera)', 'test01@example.com', '0771000001', '2028 A/L', 'Active', 'Susipwan Institute - Nugegoda', 'Colombo'),
  ('TEST-STU-02', NULL, 'නෙත්මි සිල්වා (Nethmi Silva)', 'test02@example.com', '0771000002', '2028 A/L', 'Active', 'Rotary Hall - Kandy', 'Kandy'),
  ('TEST-STU-03', NULL, 'හේරත් මුදියන්සේලාගේ තාරුක ජයසිංහ වික්‍රමසිංහ', 'test03@example.com', '0771000003', '2028 A/L', 'Active', 'Sipwin Academy of Advanced Business Studies – Kurunegala', 'Kurunegala'),
  ('TEST-STU-04', NULL, 'Dinuka Jayasinghe', 'test04@example.com', '0771000004', '2028 A/L', 'Active', 'Susipwan Institute - Nugegoda', 'Colombo'),
  ('TEST-STU-05', NULL, 'සඳුනි රත්නායක (Sanduni Rathnayake)', 'test05@example.com', '0771000005', '2028 A/L', 'Active', 'Rotary Hall - Kandy', 'Kandy'),
  ('TEST-STU-06', NULL, 'Kasun Wickramasinghe', 'test06@example.com', '0771000006', '2028 A/L', 'Active', 'Sipwin Academy of Advanced Business Studies – Kurunegala', 'Kurunegala'),
  ('TEST-STU-07', NULL, 'ඉසුරු බණ්ඩාර (Isuru Bandara)', 'test07@example.com', '0771000007', '2028 A/L', 'Active', 'Rotary Hall - Kandy', 'Kandy'),
  ('TEST-STU-08', NULL, 'Hiruni Fernando', 'test08@example.com', '0771000008', '2028 A/L', 'Active', 'Susipwan Institute - Nugegoda', 'Colombo'),
  ('TEST-STU-09', NULL, 'චමෝද් ගුණවර්ධන (Chamod Gunawardena)', 'test09@example.com', '0771000009', '2028 A/L', 'Active', 'Sipwin Academy of Advanced Business Studies – Kurunegala', 'Kurunegala'),
  ('TEST-STU-10', NULL, 'Malsha Ekanayake', 'test10@example.com', '0771000010', '2028 A/L', 'Active', 'Rotary Hall - Kandy', 'Kandy'),
  ('TEST-STU-11', NULL, 'පසිඳු විජේසිංහ', 'test11@example.com', '0771000011', '2028 A/L', 'Active', 'Susipwan Institute - Nugegoda', 'Colombo'),
  ('TEST-STU-12', NULL, 'Dilani Herath', 'test12@example.com', '0771000012', '2028 A/L', 'Active', 'Rotary Hall - Kandy', 'Kandy'),
  ('TEST-STU-13', NULL, 'රවිඳු කුමාරසිංහ', 'test13@example.com', '0771000013', '2028 A/L', 'Active', 'Sipwin Academy of Advanced Business Studies – Kurunegala', 'Kurunegala'),
  ('TEST-STU-14', NULL, 'Oshadi Silva', 'test14@example.com', '0771000014', '2028 A/L', 'Active', 'Susipwan Institute - Nugegoda', 'Colombo'),
  ('TEST-STU-15', NULL, 'ලහිරු සම්පත්', 'test15@example.com', '0771000015', '2028 A/L', 'Active', 'Rotary Hall - Kandy', 'Kandy'),
  ('TEST-STU-16', NULL, 'Amaya De Silva', 'test16@example.com', '0771000016', '2028 A/L', 'Active', 'Susipwan Institute - Nugegoda', 'Colombo'),
  ('TEST-STU-17', NULL, 'දිනෙත් මධුශංක', 'test17@example.com', '0771000017', '2028 A/L', 'Active', 'Sipwin Academy of Advanced Business Studies – Kurunegala', 'Kurunegala'),
  ('TEST-STU-18', NULL, 'Piumi Karunarathne', 'test18@example.com', '0771000018', '2028 A/L', 'Active', 'Rotary Hall - Kandy', 'Kandy'),
  ('TEST-STU-19', NULL, 'ෂෙහාන් ලක්මාල්', 'test19@example.com', '0771000019', '2028 A/L', 'Active', 'Sipwin Academy of Advanced Business Studies – Kurunegala', 'Kurunegala'),
  ('TEST-STU-20', NULL, 'Gayantha Rodrigo', 'test20@example.com', '0771000020', '2028 A/L', 'Active', 'Susipwan Institute - Nugegoda', 'Colombo'),
  ('TEST-STU-21', NULL, 'මධුෂානි කුලතුංග', 'test21@example.com', '0771000021', '2028 A/L', 'Active', 'Rotary Hall - Kandy', 'Kandy'),
  ('TEST-STU-22', NULL, 'Sithum Jayawardena', 'test22@example.com', '0771000022', '2028 A/L', 'Active', 'Sipwin Academy of Advanced Business Studies – Kurunegala', 'Kurunegala'),
  ('TEST-STU-23', NULL, 'නවෝද්‍යා සෙව්වන්දි', 'test23@example.com', '0771000023', '2028 A/L', 'Active', 'Susipwan Institute - Nugegoda', 'Colombo'),
  ('TEST-STU-24', NULL, 'Bhanuka Ranasinghe', 'test24@example.com', '0771000024', '2028 A/L', 'Active', 'Rotary Hall - Kandy', 'Kandy'),
  ('TEST-STU-25', NULL, 'අශේන් පතිරණ', 'test25@example.com', '0771000025', '2028 A/L', 'Active', 'Sipwin Academy of Advanced Business Studies – Kurunegala', 'Kurunegala'),
  ('TEST-STU-26', NULL, 'Hansika Samarasinghe', 'test26@example.com', '0771000026', '2028 A/L', 'Active', 'Susipwan Institute - Nugegoda', 'Colombo'),
  ('TEST-STU-27', NULL, 'දුලාජ් තිලකරත්න', 'test27@example.com', '0771000027', '2028 A/L', 'Active', 'Rotary Hall - Kandy', 'Kandy'),
  ('TEST-STU-28', NULL, 'Nipuni Liyanage', 'test28@example.com', '0771000028', '2028 A/L', 'Active', 'Sipwin Academy of Advanced Business Studies – Kurunegala', 'Kurunegala'),
  ('TEST-STU-29', NULL, 'විහඟ අබේසේකර', 'test29@example.com', '0771000029', '2028 A/L', 'Active', 'Susipwan Institute - Nugegoda', 'Colombo'),
  ('TEST-STU-30', NULL, 'Sachini Fonseka', 'test30@example.com', '0771000030', '2028 A/L', 'Active', 'Rotary Hall - Kandy', 'Kandy')
ON CONFLICT (id) DO UPDATE SET
  name = EXCLUDED.name,
  institute = EXCLUDED.institute,
  district = EXCLUDED.district,
  batch = EXCLUDED.batch;

-- 3. Create 2 test papers (representing 2 different sittings / papers)
INSERT INTO public.papers (id, title, subject, instructions, duration, pass_mark, status, target_batches)
VALUES
  ('TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 'Test paper for ranking verification', 60, 50, 'Published', ARRAY['2028 A/L']),
  ('TEST-UNIT1-S2', '2028 A/L Unit 01 — Kurunegala Sitting', 'Business Studies', 'Test paper for ranking verification', 60, 50, 'Published', ARRAY['2028 A/L'])
ON CONFLICT (id) DO UPDATE SET title = EXCLUDED.title, status = EXCLUDED.status;

-- 4. Insert 30 results (includes intentional tie at 92% with equal time for rank 1,2,2,4 + duplicate attempt for STU-01)
INSERT INTO public.results (id, student_id, student_name, paper_id, paper_title, subject, score, total_marks, percentage, passed, time_taken_sec, submitted_at)
VALUES
  -- STU-01 has 2 attempts (first=80%, best=96% -> tests best/first/latest)
  ('TEST-RES-01A', 'TEST-STU-01', 'කවිඳු පෙරේරා (Kavindu Perera)', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 40, 50, 80, true, 2100, now() - interval '3 days'),
  ('TEST-RES-01B', 'TEST-STU-01', 'කවිඳු පෙරේරා (Kavindu Perera)', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 48, 50, 96, true, 1850, now() - interval '2 days'),
  -- Tied at 46/50 (92%) with equal time -> both get Rank #2, next student gets Rank #4
  ('TEST-RES-02',  'TEST-STU-02', 'නෙත්මි සිල්වා (Nethmi Silva)', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 46, 50, 92, true, 1900, now() - interval '2 days'),
  ('TEST-RES-03',  'TEST-STU-03', 'හේරත් මුදියන්සේලාගේ තාරුක ජයසිංහ වික්‍රමසිංහ', 'TEST-UNIT1-S2', '2028 A/L Unit 01 — Kurunegala Sitting', 'Business Studies', 46, 50, 92, true, 1900, now() - interval '1 day'),
  ('TEST-RES-04',  'TEST-STU-04', 'Dinuka Jayasinghe', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 45, 50, 90, true, 2000, now() - interval '2 days'),
  ('TEST-RES-05',  'TEST-STU-05', 'සඳුනි රත්නායක (Sanduni Rathnayake)', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 44, 50, 88, true, 2150, now() - interval '2 days'),
  ('TEST-RES-06',  'TEST-STU-06', 'Kasun Wickramasinghe', 'TEST-UNIT1-S2', '2028 A/L Unit 01 — Gampaha Sitting', 'Business Studies', 43, 50, 86, true, 2300, now() - interval '1 day'),
  ('TEST-RES-07',  'TEST-STU-07', 'ඉසුරු බණ්ඩාර (Isuru Bandara)', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 42, 50, 84, true, 1980, now() - interval '2 days'),
  ('TEST-RES-08',  'TEST-STU-08', 'Hiruni Fernando', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 41, 50, 82, true, 2410, now() - interval '2 days'),
  ('TEST-RES-09',  'TEST-STU-09', 'චමෝද් ගුණවර්ධන (Chamod Gunawardena)', 'TEST-UNIT1-S2', '2028 A/L Unit 01 — Gampaha Sitting', 'Business Studies', 40, 50, 80, true, 2050, now() - interval '1 day'),
  ('TEST-RES-10',  'TEST-STU-10', 'Malsha Ekanayake', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 39, 50, 78, true, 2500, now() - interval '2 days'),
  ('TEST-RES-11',  'TEST-STU-11', 'පසිඳු විජේසිංහ', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 38, 50, 76, true, 2120, now() - interval '2 days'),
  ('TEST-RES-12',  'TEST-STU-12', 'Dilani Herath', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 37, 50, 74, true, 2340, now() - interval '2 days'),
  ('TEST-RES-13',  'TEST-STU-13', 'රවිඳු කුමාරසිංහ', 'TEST-UNIT1-S2', '2028 A/L Unit 01 — Gampaha Sitting', 'Business Studies', 36, 50, 72, true, 2400, now() - interval '1 day'),
  ('TEST-RES-14',  'TEST-STU-14', 'Oshadi Silva', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 35, 50, 70, true, 2580, now() - interval '2 days'),
  ('TEST-RES-15',  'TEST-STU-15', 'ලහිරු සම්පත්', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 34, 50, 68, true, 2290, now() - interval '2 days'),
  ('TEST-RES-16',  'TEST-STU-16', 'Amaya De Silva', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 33, 50, 66, true, 2610, now() - interval '2 days'),
  ('TEST-RES-17',  'TEST-STU-17', 'දිනෙත් මධුශංක', 'TEST-UNIT1-S2', '2028 A/L Unit 01 — Gampaha Sitting', 'Business Studies', 32, 50, 64, true, 2450, now() - interval '1 day'),
  ('TEST-RES-18',  'TEST-STU-18', 'Piumi Karunarathne', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 31, 50, 62, true, 2700, now() - interval '2 days'),
  ('TEST-RES-19',  'TEST-STU-19', 'ෂෙහාන් ලක්මාල්', 'TEST-UNIT1-S2', '2028 A/L Unit 01 — Gampaha Sitting', 'Business Studies', 30, 50, 60, true, 2540, now() - interval '1 day'),
  ('TEST-RES-20',  'TEST-STU-20', 'Gayantha Rodrigo', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 29, 50, 58, true, 2810, now() - interval '2 days'),
  ('TEST-RES-21',  'TEST-STU-21', 'මධුෂානි කුලතුංග', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 28, 50, 56, true, 2600, now() - interval '2 days'),
  ('TEST-RES-22',  'TEST-STU-22', 'Sithum Jayawardena', 'TEST-UNIT1-S2', '2028 A/L Unit 01 — Gampaha Sitting', 'Business Studies', 27, 50, 54, true, 2900, now() - interval '1 day'),
  ('TEST-RES-23',  'TEST-STU-23', 'නවෝද්‍යා සෙව්වන්දි', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 26, 50, 52, true, 2740, now() - interval '2 days'),
  ('TEST-RES-24',  'TEST-STU-24', 'Bhanuka Ranasinghe', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 25, 50, 50, true, 2950, now() - interval '2 days'),
  ('TEST-RES-25',  'TEST-STU-25', 'අශේන් පතිරණ', 'TEST-UNIT1-S2', '2028 A/L Unit 01 — Gampaha Sitting', 'Business Studies', 24, 50, 48, false, 2800, now() - interval '1 day'),
  ('TEST-RES-26',  'TEST-STU-26', 'Hansika Samarasinghe', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 23, 50, 46, false, 3010, now() - interval '2 days'),
  ('TEST-RES-27',  'TEST-STU-27', 'දුලාජ් තිලකරත්න', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 22, 50, 44, false, 3100, now() - interval '2 days'),
  ('TEST-RES-28',  'TEST-STU-28', 'Nipuni Liyanage', 'TEST-UNIT1-S2', '2028 A/L Unit 01 — Gampaha Sitting', 'Business Studies', 21, 50, 42, false, 3180, now() - interval '1 day'),
  ('TEST-RES-29',  'TEST-STU-29', 'විහඟ අබේසේකර', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 20, 50, 40, false, 3250, now() - interval '2 days'),
  ('TEST-RES-30',  'TEST-STU-30', 'Sachini Fonseka', 'TEST-UNIT1-S1', '2028 A/L Unit 01 — Colombo & Kandy Sitting', 'Business Studies', 19, 50, 38, false, 3300, now() - interval '2 days')
ON CONFLICT (id) DO NOTHING;

-- 5. Create a sample Ranking Group combining both sittings (published so students can see it too)
DO $$
DECLARE
  v_group_id uuid := '11111111-2222-4333-8444-555555555555';
BEGIN
  INSERT INTO public.ranking_groups (
    id, title, description, attempt_rule, combine_mode, tie_breaker_time,
    is_published, top_limit, show_marks, show_institute
  )
  VALUES (
    v_group_id,
    '2028 A/L – Unit 01 Combined Ranking',
    'Combined ranking across Colombo, Kandy & Gampaha institutes (30 test students)',
    'best',
    'best_sitting',
    true,
    true,
    NULL,
    true,
    true
  )
  ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    is_published = true;

  INSERT INTO public.ranking_group_exams (group_id, exam_type, exam_id, session_label, weight, position)
  VALUES
    (v_group_id, 'MCQ', 'TEST-UNIT1-S1', 'Colombo & Kandy Sitting', 50, 0),
    (v_group_id, 'MCQ', 'TEST-UNIT1-S2', 'Gampaha Sitting', 50, 1)
  ON CONFLICT (group_id, exam_type, exam_id) DO NOTHING;
END $$;

-- ============================================================================
-- CLEANUP SCRIPT (Run whenever you want to remove the dummy test data)
-- ============================================================================
-- DELETE FROM public.ranking_groups WHERE id = '11111111-2222-4333-8444-555555555555';
-- DELETE FROM public.results WHERE id LIKE 'TEST-RES-%';
-- DELETE FROM public.papers WHERE id LIKE 'TEST-UNIT1-%';
-- DELETE FROM public.students WHERE id LIKE 'TEST-STU-%';
