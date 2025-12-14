-- =============================================
-- DEMO DATA: YOON JAEHYUK (STUDENT) + MELLANDA KURNIAWATI (TEACHER)
-- Platform: 2521 Learning Project - Queez
-- =============================================

-- 1. CEK APAKAH YOON SUDAH ADA, JIKA BELUM BUAT
INSERT INTO users (name, email, password_hash, role, created_at) 
VALUES ('Yoon Jaehyuk', 'yoon.jaehyuk@student.com', '$2y$10$ZnVvZXpfMjUyMV9kZW1v', 'student', NOW())
ON DUPLICATE KEY UPDATE email = email;

-- Get Yoon's user_id
SET @yoon_user_id = (SELECT id FROM users WHERE email = 'yoon.jaehyuk@student.com' LIMIT 1);

-- Insert student data for Yoon
INSERT INTO students (user_id, total_points, level, leaderboard_position)
VALUES (@yoon_user_id, 250, 3, 5)
ON DUPLICATE KEY UPDATE total_points = 250, level = 3, leaderboard_position = 5;

-- Get Mellanda's user_id
SET @mellanda_user_id = (SELECT id FROM users WHERE email = 'mellanda.kurniawati@teacher.com' LIMIT 1);

-- 2. BUAT COURSE UNTUK MELLANDA
INSERT INTO courses (teacher_id, title, description, class_code, created_at)
VALUES 
(@mellanda_user_id, 'Kimia Dasar', 'Memahami konsep dasar kimia: atom, molekul, ikatan kimia, dan reaksi kimia', 'KIM001', NOW()),
(@mellanda_user_id, 'Kimia Organik', 'Mempelajari senyawa karbon, struktur organik, dan reaksi organik', 'KIM002', NOW())
ON DUPLICATE KEY UPDATE title = VALUES(title);

-- Get course IDs
SET @course_kimia_dasar = (SELECT id FROM courses WHERE class_code = 'KIM001' LIMIT 1);
SET @course_kimia_organik = (SELECT id FROM courses WHERE class_code = 'KIM002' LIMIT 1);

-- 3. ENROLLMENT - YOON BERGABUNG DENGAN MELLANDA
INSERT INTO course_enrollments (course_id, student_id, enrolled_at)
VALUES 
(@course_kimia_dasar, @yoon_user_id, NOW()),
(@course_kimia_organik, @yoon_user_id, NOW())
ON DUPLICATE KEY UPDATE enrolled_at = enrolled_at;

-- 4. BUAT QUIZ UNTUK SETIAP COURSE
INSERT INTO quizzes (course_id, title, description, time_limit, total_questions, created_at)
VALUES
(@course_kimia_dasar, 'Quiz: Struktur Atom', 'Quiz tentang proton, neutron, elektron', 30, 10, NOW()),
(@course_kimia_dasar, 'Quiz: Ikatan Kimia', 'Quiz tentang ikatan ionik dan kovalen', 25, 8, NOW()),
(@course_kimia_organik, 'Quiz: Hidrokarbon', 'Quiz tentang alkana, alkena, alkuna', 40, 12, NOW())
ON DUPLICATE KEY UPDATE title = VALUES(title);

-- 5. BUAT ASSIGNMENT DENGAN DEADLINE 12 NOVEMBER 2024
INSERT INTO assignments (course_id, title, description, due_date, created_at)
VALUES
(@course_kimia_dasar, 'Tugas: Tabel Periodik', 'Buatlah tabel periodik unsur dengan keterangan lengkap', '2024-11-12 23:59:59', NOW()),
(@course_kimia_organik, 'Tugas: Reaksi Organik', 'Analisis reaksi substitusi dan eliminasi pada senyawa organik', '2024-11-12 23:59:59', NOW())
ON DUPLICATE KEY UPDATE title = VALUES(title);

-- Get assignment IDs
SET @assignment_1 = (SELECT id FROM assignments WHERE title = 'Tugas: Tabel Periodik' LIMIT 1);
SET @assignment_2 = (SELECT id FROM assignments WHERE title = 'Reaksi Organik' LIMIT 1);

-- 6. BUAT NOTIFICATIONS UNTUK YOON
INSERT INTO notifications (user_id, type, title, message, is_read, created_at)
VALUES
(@yoon_user_id, 'assignment', 'Tugas Baru: Tabel Periodik', 'Ibu Mellanda memberikan tugas baru di Kimia Dasar. Deadline: 12 Nov 2024', 0, NOW()),
(@yoon_user_id, 'assignment', 'Reminder: Deadline Besok', 'Tugas Reaksi Organik harus dikumpulkan besok!', 0, DATE_SUB(NOW(), INTERVAL 1 DAY)),
(@yoon_user_id, 'achievement', 'Achievement Unlocked!', 'Selamat! Kamu mencapai Level 3', 1, DATE_SUB(NOW(), INTERVAL 2 DAY))
ON DUPLICATE KEY UPDATE title = VALUES(title);

-- 7. QUIZ ATTEMPTS - YOON SUDAH MENGERJAKAN BEBERAPA QUIZ
SET @quiz_1 = (SELECT id FROM quizzes WHERE title = 'Quiz: Struktur Atom' LIMIT 1);
SET @quiz_2 = (SELECT id FROM quizzes WHERE title = 'Quiz: Ikatan Kimia' LIMIT 1);

INSERT INTO quiz_attempts (quiz_id, student_id, score, total_questions, completed_at)
VALUES
(@quiz_1, @yoon_user_id, 85, 10, DATE_SUB(NOW(), INTERVAL 3 DAY)),
(@quiz_2, @yoon_user_id, 92, 8, DATE_SUB(NOW(), INTERVAL 1 DAY))
ON DUPLICATE KEY UPDATE score = VALUES(score);

-- =============================================
-- VERIFIKASI DATA
-- =============================================

SELECT '=== USERS ===' as Info;
SELECT id, name, email, role FROM users WHERE email IN ('yoon.jaehyuk@student.com', 'mellanda.kurniawati@teacher.com');

SELECT '=== COURSES ===' as Info;
SELECT c.id, c.title, c.class_code, u.name as teacher_name 
FROM courses c
JOIN users u ON c.teacher_id = u.id
WHERE c.class_code IN ('KIM001', 'KIM002');

SELECT '=== ENROLLMENTS ===' as Info;
SELECT ce.id, c.title as course, u.name as student_name
FROM course_enrollments ce
JOIN courses c ON ce.course_id = c.id
JOIN users u ON ce.student_id = u.id
WHERE u.email = 'yoon.jaehyuk@student.com';

SELECT '=== ASSIGNMENTS ===' as Info;
SELECT a.id, a.title, c.title as course, a.due_date
FROM assignments a
JOIN courses c ON a.course_id = c.id
WHERE c.teacher_id = @mellanda_user_id;

SELECT 'DEMO DATA CREATED SUCCESSFULLY!' as Result;
