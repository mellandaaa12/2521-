-- =====================================================
-- COMPLETE DEMO DATA FOR QUEEZ PROJECT
-- Teacher: demo.teacher@queez.com (Mellanda Kurniawati)
-- 24 Students, 3 Assignments, 2 Courses with Progress
-- =====================================================

USE queez_db;

-- Clean up existing demo data
DELETE FROM quiz_submissions WHERE quiz_id IN (SELECT id FROM quizzes WHERE teacher_id IN (SELECT id FROM users WHERE email = 'demo.teacher@queez.com'));
DELETE FROM quizzes WHERE teacher_id IN (SELECT id FROM users WHERE email = 'demo.teacher@queez.com');
DELETE FROM course_enrollments WHERE course_id IN (SELECT id FROM courses WHERE teacher_id IN (SELECT id FROM users WHERE email = 'demo.teacher@queez.com'));
DELETE FROM courses WHERE teacher_id IN (SELECT id FROM users WHERE email = 'demo.teacher@queez.com');
DELETE FROM auth_tokens WHERE user_id IN (SELECT id FROM users WHERE email LIKE 'student%@queez.com' OR email = 'demo.teacher@queez.com');
DELETE FROM students WHERE user_id IN (SELECT id FROM users WHERE email LIKE 'student%@queez.com');
DELETE FROM teachers WHERE user_id IN (SELECT id FROM users WHERE email = 'demo.teacher@queez.com');
DELETE FROM users WHERE email LIKE 'student%@queez.com' OR email = 'demo.teacher@queez.com';

-- =====================================================
-- 1. CREATE DEMO TEACHER
-- =====================================================
INSERT INTO users (name, email, password, phone, role, created_at, updated_at) 
VALUES (
    'Mellanda Kurniawati',
    'demo.teacher@queez.com',
    '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', -- teacher123
    '081234567890',
    'teacher',
    NOW(),
    NOW()
);

SET @teacher_user_id = LAST_INSERT_ID();

INSERT INTO teachers (user_id, institution, subject, created_at) 
VALUES (@teacher_user_id, 'SMA Negeri 1 Jakarta', 'Kimia', NOW());

-- =====================================================
-- 2. CREATE 24 STUDENTS
-- =====================================================
INSERT INTO users (name, email, password, phone, role, created_at) VALUES
('Andi Pratama', 'student1@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812001', 'student', NOW()),
('Budi Santoso', 'student2@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812002', 'student', NOW()),
('Citra Dewi', 'student3@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812003', 'student', NOW()),
('Dina Putri', 'student4@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812004', 'student', NOW()),
('Eka Saputra', 'student5@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812005', 'student', NOW()),
('Farah Zahra', 'student6@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812006', 'student', NOW()),
('Gilang Ramadhan', 'student7@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812007', 'student', NOW()),
('Hana Lestari', 'student8@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812008', 'student', NOW()),
('Indra Wijaya', 'student9@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812009', 'student', NOW()),
('Joko Widodo', 'student10@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812010', 'student', NOW()),
('Kartika Sari', 'student11@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812011', 'student', NOW()),
('Lina Marlina', 'student12@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812012', 'student', NOW()),
('Made Suartana', 'student13@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812013', 'student', NOW()),
('Nina Amalia', 'student14@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812014', 'student', NOW()),
('Omar Abdullah', 'student15@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812015', 'student', NOW()),
('Putri Ayu', 'student16@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812016', 'student', NOW()),
('Qori Nur', 'student17@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812017', 'student', NOW()),
('Rina Susanti', 'student18@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812018', 'student', NOW()),
('Siti Nurhaliza', 'student19@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812019', 'student', NOW()),
('Tono Sumarno', 'student20@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812020', 'student', NOW()),
('Umar Bakri', 'student21@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812021', 'student', NOW()),
('Vina Oktavia', 'student22@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812022', 'student', NOW()),
('Wawan Setiawan', 'student23@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812023', 'student', NOW()),
('Yuli Rahayu', 'student24@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0812024', 'student', NOW());

-- Create students profile
INSERT INTO students (user_id, school, grade, points, created_at)
SELECT id, 'SMA Negeri 1 Jakarta', '11', 0, NOW() 
FROM users 
WHERE email LIKE 'student%@queez.com';

-- =====================================================
-- 3. CREATE 2 COURSES
-- =====================================================
INSERT INTO courses (teacher_id, title, description, created_at) VALUES
(@teacher_user_id, 'Kimia Dasar', 'Pelajaran kimia untuk kelas 11 semester 1', NOW()),
(@teacher_user_id, 'Kimia Organik', 'Pelajaran kimia organik untuk kelas 11 semester 2', NOW());

SET @course1_id = (SELECT id FROM courses WHERE title = 'Kimia Dasar' AND teacher_id = @teacher_user_id);
SET @course2_id = (SELECT id FROM courses WHERE title = 'Kimia Organik' AND teacher_id = @teacher_user_id);

-- Enroll all 24 students to both courses
INSERT INTO course_enrollments (course_id, student_id, enrolled_at)
SELECT @course1_id, id, NOW() FROM users WHERE email LIKE 'student%@queez.com';

INSERT INTO course_enrollments (course_id, student_id, enrolled_at)
SELECT @course2_id, id, NOW() FROM users WHERE email LIKE 'student%@queez.com';

-- =====================================================
-- 4. CREATE 3 ASSIGNMENTS (QUIZZES)
-- =====================================================
INSERT INTO quizzes (teacher_id, title, description, time_limit, created_at) VALUES
(@teacher_user_id, 'Quiz Kimia Dasar - Atom dan Molekul', 'Quiz tentang struktur atom dan molekul', 30, NOW()),
(@teacher_user_id, 'Quiz Kimia Dasar - Tabel Periodik', 'Quiz tentang tabel periodik unsur', 25, NOW()),
(@teacher_user_id, 'Quiz Kimia Organik - Hidrokarbon', 'Quiz tentang senyawa hidrokarbon', 40, NOW());

SET @quiz1_id = (SELECT id FROM quizzes WHERE title LIKE '%Atom dan Molekul%' AND teacher_id = @teacher_user_id);
SET @quiz2_id = (SELECT id FROM quizzes WHERE title LIKE '%Tabel Periodik%' AND teacher_id = @teacher_user_id);
SET @quiz3_id = (SELECT id FROM quizzes WHERE title LIKE '%Hidrokarbon%' AND teacher_id = @teacher_user_id);

-- =====================================================
-- 5. CREATE QUIZ SUBMISSIONS (PROGRESS DATA)
-- =====================================================

-- QUIZ 1 (Atom dan Molekul): 18/24 students completed (75%)
INSERT INTO quiz_submissions (quiz_id, student_id, score, completed_at) VALUES
(@quiz1_id, (SELECT id FROM users WHERE email = 'student1@queez.com'), 85, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student2@queez.com'), 90, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student3@queez.com'), 78, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student4@queez.com'), 92, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student5@queez.com'), 88, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student6@queez.com'), 95, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student7@queez.com'), 82, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student8@queez.com'), 87, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student9@queez.com'), 91, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student10@queez.com'), 79, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student11@queez.com'), 86, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student12@queez.com'), 93, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student13@queez.com'), 84, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student14@queez.com'), 89, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student15@queez.com'), 77, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student16@queez.com'), 94, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student17@queez.com'), 81, NOW()),
(@quiz1_id, (SELECT id FROM users WHERE email = 'student18@queez.com'), 88, NOW());
-- Students 19-24 NOT completed (6 students belum mengerjakan)

-- QUIZ 2 (Tabel Periodik): 12/24 students completed (50%)
INSERT INTO quiz_submissions (quiz_id, student_id, score, completed_at) VALUES
(@quiz2_id, (SELECT id FROM users WHERE email = 'student1@queez.com'), 92, NOW()),
(@quiz2_id, (SELECT id FROM users WHERE email = 'student2@queez.com'), 88, NOW()),
(@quiz2_id, (SELECT id FROM users WHERE email = 'student3@queez.com'), 85, NOW()),
(@quiz2_id, (SELECT id FROM users WHERE email = 'student4@queez.com'), 90, NOW()),
(@quiz2_id, (SELECT id FROM users WHERE email = 'student5@queez.com'), 87, NOW()),
(@quiz2_id, (SELECT id FROM users WHERE email = 'student6@queez.com'), 94, NOW()),
(@quiz2_id, (SELECT id FROM users WHERE email = 'student7@queez.com'), 86, NOW()),
(@quiz2_id, (SELECT id FROM users WHERE email = 'student8@queez.com'), 91, NOW()),
(@quiz2_id, (SELECT id FROM users WHERE email = 'student9@queez.com'), 83, NOW()),
(@quiz2_id, (SELECT id FROM users WHERE email = 'student10@queez.com'), 89, NOW()),
(@quiz2_id, (SELECT id FROM users WHERE email = 'student11@queez.com'), 92, NOW()),
(@quiz2_id, (SELECT id FROM users WHERE email = 'student12@queez.com'), 88, NOW());
-- Students 13-24 NOT completed (12 students belum mengerjakan)

-- QUIZ 3 (Hidrokarbon): 6/24 students completed (25%)
INSERT INTO quiz_submissions (quiz_id, student_id, score, completed_at) VALUES
(@quiz3_id, (SELECT id FROM users WHERE email = 'student1@queez.com'), 95, NOW()),
(@quiz3_id, (SELECT id FROM users WHERE email = 'student2@queez.com'), 91, NOW()),
(@quiz3_id, (SELECT id FROM users WHERE email = 'student3@queez.com'), 87, NOW()),
(@quiz3_id, (SELECT id FROM users WHERE email = 'student4@queez.com'), 93, NOW()),
(@quiz3_id, (SELECT id FROM users WHERE email = 'student5@queez.com'), 89, NOW()),
(@quiz3_id, (SELECT id FROM users WHERE email = 'student6@queez.com'), 96, NOW());
-- Students 7-24 NOT completed (18 students belum mengerjakan)

-- =====================================================
-- 6. VERIFY DATA
-- =====================================================
SELECT '=== DEMO TEACHER ===' as info;
SELECT id, name, email, role FROM users WHERE email = 'demo.teacher@queez.com';

SELECT '=== TOTAL STUDENTS ===' as info;
SELECT COUNT(*) as total_students FROM users WHERE role = 'student' AND email LIKE 'student%@queez.com';

SELECT '=== COURSES ===' as info;
SELECT id, title, description FROM courses WHERE teacher_id = @teacher_user_id;

SELECT '=== QUIZZES/ASSIGNMENTS ===' as info;
SELECT id, title, description FROM quizzes WHERE teacher_id = @teacher_user_id;

SELECT '=== QUIZ 1 PROGRESS ===' as info;
SELECT 
    (SELECT COUNT(*) FROM quiz_submissions WHERE quiz_id = @quiz1_id) as completed_students,
    24 as total_students,
    ROUND((SELECT COUNT(*) FROM quiz_submissions WHERE quiz_id = @quiz1_id) / 24 * 100, 2) as percentage;

SELECT '=== QUIZ 2 PROGRESS ===' as info;
SELECT 
    (SELECT COUNT(*) FROM quiz_submissions WHERE quiz_id = @quiz2_id) as completed_students,
    24 as total_students,
    ROUND((SELECT COUNT(*) FROM quiz_submissions WHERE quiz_id = @quiz2_id) / 24 * 100, 2) as percentage;

SELECT '=== QUIZ 3 PROGRESS ===' as info;
SELECT 
    (SELECT COUNT(*) FROM quiz_submissions WHERE quiz_id = @quiz3_id) as completed_students,
    24 as total_students,
    ROUND((SELECT COUNT(*) FROM quiz_submissions WHERE quiz_id = @quiz3_id) / 24 * 100, 2) as percentage;

-- =====================================================
-- SUMMARY
-- =====================================================
-- Teacher: demo.teacher@queez.com (password: teacher123)
-- Total Students: 24
-- Total Courses: 2 (Kimia Dasar, Kimia Organik)
-- Total Assignments: 3
-- 
-- Progress:
-- - Quiz 1 (Atom dan Molekul): 18/24 = 75%
-- - Quiz 2 (Tabel Periodik): 12/24 = 50%
-- - Quiz 3 (Hidrokarbon): 6/24 = 25%
-- =====================================================
