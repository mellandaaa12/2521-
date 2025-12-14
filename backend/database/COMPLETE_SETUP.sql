-- =============================================
-- COMPLETE DATABASE SETUP - 2521 LEARNING PROJECT (QUEEZ)
-- Run this file ONCE to setup all tables and demo data
-- =============================================

-- =============================================
-- 1. FIX ASSIGNMENTS TABLE (course_id must be NOT NULL)
-- =============================================
ALTER TABLE assignments 
MODIFY COLUMN course_id INT NOT NULL;

-- =============================================
-- 2. DEMO USER - YOON JAEHYUK (STUDENT)
-- =============================================
-- Password: queez2521 (hashed)
INSERT INTO users (name, email, password_hash, role, created_at) 
VALUES ('Yoon Jaehyuk', 'yoon.jaehyuk@student.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'student', NOW())
ON DUPLICATE KEY UPDATE name = 'Yoon Jaehyuk';

-- Get Yoon's user_id
SET @yoon_user_id = (SELECT id FROM users WHERE email = 'yoon.jaehyuk@student.com' LIMIT 1);

-- Create student record for Yoon
INSERT INTO students (user_id, total_points, level, leaderboard_position)
VALUES (@yoon_user_id, 250, 3, 5)
ON DUPLICATE KEY UPDATE total_points = 250, level = 3, leaderboard_position = 5;

-- =============================================
-- 3. DEMO USER - MELLANDA KURNIAWATI (TEACHER)
-- =============================================
-- Password: queez2521 (hashed)
INSERT INTO users (name, email, password_hash, role, created_at) 
VALUES ('Mellanda Kurniawati', 'mellanda.kurniawati@teacher.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'teacher', NOW())
ON DUPLICATE KEY UPDATE name = 'Mellanda Kurniawati';

-- Get Mellanda's user_id
SET @mellanda_user_id = (SELECT id FROM users WHERE email = 'mellanda.kurniawati@teacher.com' LIMIT 1);

-- Create teacher record for Mellanda
INSERT INTO teachers (user_id, bio, school_name)
VALUES (@mellanda_user_id, 'Guru Kimia berpengalaman 10 tahun', 'SMA Negeri 1 Jakarta')
ON DUPLICATE KEY UPDATE bio = 'Guru Kimia berpengalaman 10 tahun', school_name = 'SMA Negeri 1 Jakarta';

-- =============================================
-- 4. COURSES - MELLANDA'S CLASSES
-- =============================================
INSERT INTO courses (teacher_id, title, description, class_code, created_at)
VALUES 
(@mellanda_user_id, 'Kimia Dasar', 'Memahami konsep dasar kimia: atom, molekul, ikatan kimia, dan reaksi kimia', 'KIM001', NOW()),
(@mellanda_user_id, 'Kimia Organik', 'Mempelajari senyawa karbon, struktur organik, dan reaksi organik', 'KIM002', NOW())
ON DUPLICATE KEY UPDATE description = VALUES(description);

-- Get course IDs
SET @course_kimia_dasar = (SELECT id FROM courses WHERE class_code = 'KIM001' AND teacher_id = @mellanda_user_id LIMIT 1);
SET @course_kimia_organik = (SELECT id FROM courses WHERE class_code = 'KIM002' AND teacher_id = @mellanda_user_id LIMIT 1);

-- =============================================
-- 5. ENROLLMENT - YOON JOIN MELLANDA'S CLASSES
-- =============================================
INSERT INTO course_enrollments (course_id, student_id, enrolled_at)
VALUES 
(@course_kimia_dasar, @yoon_user_id, NOW()),
(@course_kimia_organik, @yoon_user_id, NOW())
ON DUPLICATE KEY UPDATE enrolled_at = enrolled_at;

-- =============================================
-- 6. QUIZZES FOR EACH COURSE
-- =============================================
INSERT INTO quizzes (course_id, title, description, time_limit, total_questions, created_at)
VALUES
(@course_kimia_dasar, 'Quiz: Struktur Atom', 'Quiz tentang proton, neutron, elektron', 30, 10, NOW()),
(@course_kimia_dasar, 'Quiz: Ikatan Kimia', 'Quiz tentang ikatan ionik dan kovalen', 25, 8, NOW()),
(@course_kimia_organik, 'Quiz: Hidrokarbon', 'Quiz tentang alkana, alkena, alkuna', 40, 12, NOW())
ON DUPLICATE KEY UPDATE title = VALUES(title);

-- =============================================
-- 7. ASSIGNMENTS WITH DEADLINE NOVEMBER 12, 2024
-- =============================================
-- IMPORTANT: Due date is 2024-11-12 for testing calendar
INSERT INTO assignments (course_id, title, description, due_date, teacher_id, created_at)
VALUES
(@course_kimia_dasar, 'Tugas: Tabel Periodik', 'Buatlah tabel periodik unsur dengan keterangan lengkap untuk setiap golongan', '2024-11-12 23:59:59', @mellanda_user_id, NOW()),
(@course_kimia_organik, 'Tugas: Reaksi Organik', 'Analisis mekanisme reaksi substitusi dan eliminasi pada senyawa organik', '2024-11-12 23:59:59', @mellanda_user_id, NOW()),
(@course_kimia_dasar, 'Tugas: Ikatan Kimia', 'Jelaskan perbedaan ikatan ionik, kovalen, dan logam dengan contoh', '2024-11-18 23:59:59', @mellanda_user_id, NOW())
ON DUPLICATE KEY UPDATE description = VALUES(description);

-- =============================================
-- 8. QUIZ ATTEMPTS - YOON'S COMPLETED QUIZZES
-- =============================================
SET @quiz_1 = (SELECT id FROM quizzes WHERE title = 'Quiz: Struktur Atom' AND course_id = @course_kimia_dasar LIMIT 1);
SET @quiz_2 = (SELECT id FROM quizzes WHERE title = 'Quiz: Ikatan Kimia' AND course_id = @course_kimia_dasar LIMIT 1);

INSERT INTO quiz_attempts (quiz_id, student_id, score, total_questions, completed_at)
VALUES
(@quiz_1, @yoon_user_id, 85, 10, DATE_SUB(NOW(), INTERVAL 3 DAY)),
(@quiz_2, @yoon_user_id, 92, 8, DATE_SUB(NOW(), INTERVAL 1 DAY))
ON DUPLICATE KEY UPDATE score = VALUES(score);

-- =============================================
-- 9. NOTIFICATIONS FOR YOON
-- =============================================
INSERT INTO notifications (user_id, type, title, message, is_read, created_at)
VALUES
(@yoon_user_id, 'assignment', 'Tugas Baru: Tabel Periodik', 'Ibu Mellanda memberikan tugas baru di Kimia Dasar. Deadline: 12 Nov 2024', 0, DATE_SUB(NOW(), INTERVAL 2 HOUR)),
(@yoon_user_id, 'assignment', 'Reminder: Deadline Besok!', 'Jangan lupa! Tugas Reaksi Organik deadline besok 12 Nov 2024', 0, DATE_SUB(NOW(), INTERVAL 5 HOUR)),
(@yoon_user_id, 'achievement', 'Level Up! 🎉', 'Selamat! Kamu naik ke Level 3. Keep learning!', 1, DATE_SUB(NOW(), INTERVAL 2 DAY)),
(@yoon_user_id, 'quiz', 'Quiz Baru Tersedia', 'Quiz Hidrokarbon sudah bisa dikerjakan di Kimia Organik', 0, DATE_SUB(NOW(), INTERVAL 1 DAY))
ON DUPLICATE KEY UPDATE title = VALUES(title);

-- =============================================
-- 10. VERIFICATION QUERIES
-- =============================================

SELECT '========================================' as '';
SELECT 'VERIFICATION: DEMO DATA CREATED' as '';
SELECT '========================================' as '';

SELECT '' as '';
SELECT '=== 1. USERS ===' as Info;
SELECT id, name, email, role, created_at FROM users 
WHERE email IN ('yoon.jaehyuk@student.com', 'mellanda.kurniawati@teacher.com');

SELECT '' as '';
SELECT '=== 2. COURSES (MELLANDA) ===' as Info;
SELECT c.id, c.title, c.class_code, c.description, u.name as teacher_name 
FROM courses c
JOIN users u ON c.teacher_id = u.id
WHERE c.teacher_id = @mellanda_user_id;

SELECT '' as '';
SELECT '=== 3. ENROLLMENTS (YOON) ===' as Info;
SELECT ce.id, c.title as course_title, u.name as student_name, ce.enrolled_at
FROM course_enrollments ce
JOIN courses c ON ce.course_id = c.id
JOIN users u ON ce.student_id = u.id
WHERE ce.student_id = @yoon_user_id;

SELECT '' as '';
SELECT '=== 4. ASSIGNMENTS (WITH DEADLINES) ===' as Info;
SELECT a.id, a.title, c.title as course, a.due_date,
       CASE 
           WHEN a.due_date < NOW() THEN 'OVERDUE'
           WHEN DATE(a.due_date) = CURDATE() THEN 'DUE TODAY'
           ELSE 'UPCOMING'
       END as status
FROM assignments a
JOIN courses c ON a.course_id = c.id
WHERE c.teacher_id = @mellanda_user_id
ORDER BY a.due_date;

SELECT '' as '';
SELECT '=== 5. QUIZZES ===' as Info;
SELECT q.id, q.title, c.title as course, q.total_questions
FROM quizzes q
JOIN courses c ON q.course_id = c.id
WHERE c.teacher_id = @mellanda_user_id;

SELECT '' as '';
SELECT '=== 6. NOTIFICATIONS (YOON) ===' as Info;
SELECT id, type, title, message, is_read, created_at
FROM notifications
WHERE user_id = @yoon_user_id
ORDER BY created_at DESC;

SELECT '' as '';
SELECT '========================================' as '';
SELECT '✅ SETUP COMPLETE!' as Result;
SELECT 'Login credentials:' as '';
SELECT 'Student - Email: yoon.jaehyuk@student.com | Password: queez2521' as '';
SELECT 'Teacher - Email: mellanda.kurniawati@teacher.com | Password: queez2521' as '';
SELECT '========================================' as '';
