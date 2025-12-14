-- Update database structure for student-teacher relationship with class codes
-- Date: 2024-11-13

-- Add class_code to teachers
ALTER TABLE users ADD COLUMN IF NOT EXISTS class_code VARCHAR(10) UNIQUE;

-- Create teacher_students relationship table
CREATE TABLE IF NOT EXISTS teacher_students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_id INT NOT NULL,
    student_id INT NOT NULL,
    enrolled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('active', 'inactive') DEFAULT 'active',
    FOREIGN KEY (teacher_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_enrollment (teacher_id, student_id)
);

-- Create assignments table
CREATE TABLE IF NOT EXISTS assignments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_id INT NOT NULL,
    course_id INT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (teacher_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE SET NULL
);

-- Create assignment_submissions table
CREATE TABLE IF NOT EXISTS assignment_submissions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    assignment_id INT NOT NULL,
    student_id INT NOT NULL,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    score INT,
    feedback TEXT,
    status ENUM('submitted', 'graded', 'late') DEFAULT 'submitted',
    FOREIGN KEY (assignment_id) REFERENCES assignments(id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_submission (assignment_id, student_id)
);

-- Create notifications table
CREATE TABLE IF NOT EXISTS notifications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    type ENUM('material', 'assignment', 'grade', 'announcement') NOT NULL,
    title VARCHAR(255) NOT NULL,
    message TEXT,
    reference_id INT,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Update demo teacher with class code
UPDATE users 
SET class_code = 'CHEM2521' 
WHERE email = 'demo.teacher@queez.com';

-- Insert demo student account: Yoon Jaehyuk
INSERT INTO users (name, email, password, role, phone, created_at) 
VALUES (
    'Yoon Jaehyuk',
    'demo.student@queez.com',
    '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', -- password: student123
    'student',
    '081234567890',
    NOW()
)
ON DUPLICATE KEY UPDATE name = 'Yoon Jaehyuk';

-- Enroll Yoon Jaehyuk under Mellanda Kurniawati
INSERT INTO teacher_students (teacher_id, student_id, enrolled_at)
SELECT 
    (SELECT id FROM users WHERE email = 'demo.teacher@queez.com'),
    (SELECT id FROM users WHERE email = 'demo.student@queez.com'),
    NOW()
ON DUPLICATE KEY UPDATE status = 'active';

-- Create sample assignment with due date
INSERT INTO assignments (teacher_id, course_id, title, description, due_date, created_at)
SELECT 
    (SELECT id FROM users WHERE email = 'demo.teacher@queez.com'),
    (SELECT id FROM courses WHERE title = 'Kimia Dasar' LIMIT 1),
    'Tugas Struktur Atom dan Molekul',
    'Kerjakan soal-soal tentang struktur atom dan molekul dari buku paket halaman 45-50',
    '2024-11-12',
    '2024-11-05 10:00:00'
ON DUPLICATE KEY UPDATE title = 'Tugas Struktur Atom dan Molekul';

-- Create notification for material upload
INSERT INTO notifications (user_id, type, title, message, created_at)
SELECT 
    (SELECT id FROM users WHERE email = 'demo.student@queez.com'),
    'material',
    'Materi Baru: Kimia Dasar',
    'Bu Mellanda Kurniawati telah mengupload materi baru "Struktur Atom dan Molekul"',
    '2024-11-04 14:30:00'
ON DUPLICATE KEY UPDATE title = 'Materi Baru: Kimia Dasar';

INSERT INTO notifications (user_id, type, title, message, created_at)
SELECT 
    (SELECT id FROM users WHERE email = 'demo.student@queez.com'),
    'assignment',
    'Tugas Baru: Kimia Dasar',
    'Bu Mellanda Kurniawati telah memberikan tugas baru dengan deadline 12 November 2024',
    '2024-11-05 10:00:00'
ON DUPLICATE KEY UPDATE title = 'Tugas Baru: Kimia Dasar';

-- Verify data
SELECT 'Demo Accounts:' as Info;
SELECT name, email, role, class_code FROM users WHERE email IN ('demo.teacher@queez.com', 'demo.student@queez.com');

SELECT 'Enrollment:' as Info;
SELECT 
    t.name as teacher_name,
    s.name as student_name,
    ts.enrolled_at,
    ts.status
FROM teacher_students ts
JOIN users t ON ts.teacher_id = t.id
JOIN users s ON ts.student_id = s.id;
