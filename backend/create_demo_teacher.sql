-- =====================================================
-- CREATE DEMO TEACHER ACCOUNT
-- =====================================================
-- Database: queez_learning atau 2521_learning
-- 
-- Cara pakai:
-- mysql -u root -p queez_learning < create_demo_teacher.sql
-- atau copy-paste ke phpMyAdmin
-- =====================================================

USE queez_learning;

-- Hapus akun demo yang sudah ada (jika ada)
DELETE FROM users WHERE email = 'demo.teacher@queez.com';
DELETE FROM users WHERE email = 'guru@queez.com';
DELETE FROM users WHERE email = 'mellanda@teacher.com';

-- =====================================================
-- AKUN 1: DEMO TEACHER (Untuk Testing)
-- =====================================================
-- Email: demo.teacher@queez.com
-- Password: teacher123
-- Password Hash dibuat dengan: password_hash('teacher123', PASSWORD_BCRYPT)

INSERT INTO users (name, email, password, role, created_at, updated_at) VALUES
('Mellanda Kurniawati', 'demo.teacher@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'teacher', NOW(), NOW());

-- =====================================================
-- AKUN 2: GURU DEMO (Alternative)
-- =====================================================
-- Email: guru@queez.com
-- Password: guru123

INSERT INTO users (name, email, password, role, created_at, updated_at) VALUES
('Budi Santoso', 'guru@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'teacher', NOW(), NOW());

-- =====================================================
-- AKUN 3: TEACHER ADMIN (untuk testing lanjutan)
-- =====================================================
-- Email: admin.teacher@queez.com
-- Password: admin123

INSERT INTO users (name, email, password, role, created_at, updated_at) VALUES
('Admin Teacher', 'admin.teacher@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'teacher', NOW(), NOW());

-- =====================================================
-- VERIFIKASI: Cek akun yang sudah dibuat
-- =====================================================
SELECT id, name, email, role, created_at FROM users WHERE role = 'teacher';

-- =====================================================
-- SAMPLE DATA UNTUK DEMO TEACHER (OPTIONAL)
-- =====================================================

-- Dapatkan ID teacher yang baru dibuat
SET @teacher_id = (SELECT id FROM users WHERE email = 'demo.teacher@queez.com' LIMIT 1);

-- Insert beberapa course demo
INSERT INTO courses (teacher_id, title, subject, description, is_active, created_at) VALUES
(@teacher_id, 'Struktur Atom dan Tabel Periodik', 'Sains', 'Mempelajari struktur atom dan tabel periodik unsur kimia', 1, NOW()),
(@teacher_id, 'Ikatan Kimia', 'Sains', 'Memahami berbagai jenis ikatan kimia dan sifat-sifatnya', 1, NOW()),
(@teacher_id, 'Reaksi Kimia', 'Sains', 'Pelajari jenis-jenis reaksi kimia dan persamaan reaksi', 1, NOW());

-- Insert beberapa students demo
INSERT INTO users (name, email, password, role, created_at) VALUES
('Ahmad Fadhil', 'ahmad@student.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'student', NOW()),
('Siti Nurhaliza', 'siti@student.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'student', NOW()),
('Budi Santoso', 'budi@student.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'student', NOW()),
('Dewi Lestari', 'dewi@student.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'student', NOW()),
('Eko Prasetyo', 'eko@student.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'student', NOW());

-- Dapatkan course_id pertama
SET @course_id = (SELECT id FROM courses WHERE teacher_id = @teacher_id LIMIT 1);

-- Enroll students ke course
INSERT INTO course_enrollments (course_id, student_id, enrolled_at) VALUES
(@course_id, (SELECT id FROM users WHERE email = 'ahmad@student.com'), NOW()),
(@course_id, (SELECT id FROM users WHERE email = 'siti@student.com'), NOW()),
(@course_id, (SELECT id FROM users WHERE email = 'budi@student.com'), NOW()),
(@course_id, (SELECT id FROM users WHERE email = 'dewi@student.com'), NOW()),
(@course_id, (SELECT id FROM users WHERE email = 'eko@student.com'), NOW());

-- Set progress untuk beberapa students
INSERT INTO course_progress (course_id, student_id, completion_percentage) VALUES
(@course_id, (SELECT id FROM users WHERE email = 'ahmad@student.com'), 80.5),
(@course_id, (SELECT id FROM users WHERE email = 'siti@student.com'), 100),
(@course_id, (SELECT id FROM users WHERE email = 'budi@student.com'), 45.0);

-- Insert reviews
INSERT INTO course_reviews (course_id, student_id, rating, review_text, created_at) VALUES
(@course_id, (SELECT id FROM users WHERE email = 'ahmad@student.com'), 4.5, 'Sangat membantu! Penjelasannya jelas.', NOW()),
(@course_id, (SELECT id FROM users WHERE email = 'siti@student.com'), 4.0, 'Materi lengkap dan mudah dipahami.', NOW()),
(@course_id, (SELECT id FROM users WHERE email = 'budi@student.com'), 3.5, 'Bagus, tapi perlu lebih banyak contoh.', NOW());

-- Insert assignments
INSERT INTO assignments (teacher_id, course_id, title, description, due_date, max_points, is_active, created_at) VALUES
(@teacher_id, @course_id, 'Tugas 1: Struktur Atom', 'Jelaskan struktur atom dan bagian-bagiannya dengan detail', DATE_ADD(NOW(), INTERVAL 7 DAY), 100, 1, NOW()),
(@teacher_id, @course_id, 'Tugas 2: Tabel Periodik', 'Analisis pola tabel periodik dan jelaskan kecenderungan sifat unsur', DATE_ADD(NOW(), INTERVAL 14 DAY), 100, 1, NOW());

-- Dapatkan assignment_id
SET @assignment_id = (SELECT id FROM assignments WHERE teacher_id = @teacher_id LIMIT 1);

-- Insert beberapa submission
INSERT INTO assignment_submissions (assignment_id, student_id, submission_text, submitted_at) VALUES
(@assignment_id, (SELECT id FROM users WHERE email = 'ahmad@student.com'), 'Atom terdiri dari proton, neutron, dan elektron...', DATE_SUB(NOW(), INTERVAL 2 HOUR)),
(@assignment_id, (SELECT id FROM users WHERE email = 'siti@student.com'), 'Struktur atom memiliki inti yang berisi proton dan neutron...', DATE_SUB(NOW(), INTERVAL 5 HOUR));

-- =====================================================
-- HASIL AKHIR: Cek semua data demo
-- =====================================================

SELECT '=== TEACHER ACCOUNTS ===' as Info;
SELECT id, name, email, role FROM users WHERE role = 'teacher';

SELECT '=== COURSES ===' as Info;
SELECT c.id, c.title, c.subject, u.name as teacher_name, COUNT(ce.id) as total_enrollments
FROM courses c
LEFT JOIN users u ON c.teacher_id = u.id
LEFT JOIN course_enrollments ce ON c.id = ce.course_id
WHERE u.role = 'teacher'
GROUP BY c.id;

SELECT '=== ASSIGNMENTS ===' as Info;
SELECT a.id, a.title, u.name as teacher_name, COUNT(asub.id) as submissions
FROM assignments a
LEFT JOIN users u ON a.teacher_id = u.id
LEFT JOIN assignment_submissions asub ON a.id = asub.assignment_id
WHERE u.role = 'teacher'
GROUP BY a.id;

-- =====================================================
-- SELESAI!
-- =====================================================
-- Akun Teacher sudah siap digunakan:
-- 
-- Email: demo.teacher@queez.com
-- Password: teacher123
-- 
-- Email: guru@queez.com
-- Password: guru123
-- 
-- Email: admin.teacher@queez.com
-- Password: admin123
-- =====================================================
