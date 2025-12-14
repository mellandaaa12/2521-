-- ============================================
-- RESET SUPABASE DATA - QUEEZ LEARNING PLATFORM
-- ============================================
-- Script ini akan menghapus SEMUA data yang berantakan dan mengembalikan ke data default
-- ⚠️ HATI-HATI: Ini akan menghapus SEMUA data termasuk data akun yang sedang Anda coba!
-- 
-- Jalankan di Supabase SQL Editor: https://app.supabase.com/project/qejgxkkaqhstkjdbjqyf/sql
-- ============================================

-- ============================================
-- STEP 1: HAPUS SEMUA DATA DALAM URUTAN YANG BENAR (respek foreign key)
-- ============================================

-- Hapus data dari tabel yang bergantung terlebih dahulu
DELETE FROM notifications;
DELETE FROM quiz_submissions;
DELETE FROM questions;
DELETE FROM quizzes;
DELETE FROM materials;
DELETE FROM class_students;
DELETE FROM classes;
DELETE FROM todos;
DELETE FROM notes;
DELETE FROM users;

-- ============================================
-- STEP 2: INSERT DATA DEFAULT KEMBALI
-- ============================================

-- GURU: guru@queez.com / password123
INSERT INTO users (id, email, password, name, role, avatar, phone, address, created_at)
VALUES (
  'teacher_001',
  'guru@queez.com',
  'password123',
  'Mellanda Kurniawati',
  'teacher',
  'https://ui-avatars.com/api/?name=Mellanda+Kurniawati&background=4fb6e1&color=fff',
  '081234567890',
  'Bandung, Indonesia',
  NOW()
);

-- MURID: murid@queez.com / password123
INSERT INTO users (id, email, password, name, role, avatar, phone, address, created_at)
VALUES (
  'student_001',
  'murid@queez.com',
  'password123',
  'Eka Yunizar',
  'student',
  'https://ui-avatars.com/api/?name=Eka+Yunizar&background=4870aa&color=fff',
  '081234567891',
  'Jakarta, Indonesia',
  NOW()
);

-- MURID 2: murid2@queez.com / password123
INSERT INTO users (id, email, password, name, role, avatar, phone, address, created_at)
VALUES (
  'student_002',
  'murid2@queez.com',
  'password123',
  'Ahmad Zaki',
  'student',
  'https://ui-avatars.com/api/?name=Ahmad+Zaki&background=4870aa&color=fff',
  '081234567892',
  'Surabaya, Indonesia',
  NOW()
);

-- ============================================
-- INSERT TEST CLASS
-- ============================================

INSERT INTO classes (id, name, description, code, teacher_id, created_at)
VALUES (
  'class_001',
  'Matematika Kelas 10A',
  'Kelas matematika untuk siswa kelas 10A dengan fokus pada aljabar dan geometri',
  'MTK10A',
  'teacher_001',
  NOW()
);

INSERT INTO classes (id, name, description, code, teacher_id, created_at)
VALUES (
  'class_002',
  'Matematika Kelas 10B',
  'Kelas matematika untuk siswa kelas 10B dengan fokus pada trigonometri',
  'MTK10B',
  'teacher_001',
  NOW()
);

-- Add students to classes
INSERT INTO class_students (class_id, student_id)
VALUES 
  ('class_001', 'student_001'),
  ('class_001', 'student_002'),
  ('class_002', 'student_001');

-- ============================================
-- INSERT TEST MATERIAL
-- ============================================

INSERT INTO materials (id, class_id, teacher_id, title, description, content, file_url, file_type, created_at)
VALUES (
  'material_001',
  'class_001',
  'teacher_001',
  'Pengenalan Aljabar Linear',
  'Materi dasar tentang aljabar linear, persamaan linear, dan sistem persamaan',
  'Aljabar linear adalah cabang matematika yang mempelajari vektor, ruang vektor, transformasi linear, dan sistem persamaan linear.',
  NULL,
  NULL,
  NOW()
);

INSERT INTO materials (id, class_id, teacher_id, title, description, content, file_url, file_type, created_at)
VALUES (
  'material_002',
  'class_001',
  'teacher_001',
  'Fungsi Kuadrat dan Grafik',
  'Pembelajaran tentang fungsi kuadrat, rumus abc, dan cara menggambar grafik parabola',
  'Fungsi kuadrat adalah fungsi dengan bentuk f(x) = ax² + bx + c, dimana a ≠ 0',
  NULL,
  NULL,
  NOW()
);

-- ============================================
-- INSERT TEST QUIZ
-- ============================================

INSERT INTO quizzes (id, class_id, teacher_id, title, description, time_limit, is_active, created_at)
VALUES (
  'quiz_001',
  'class_001',
  'teacher_001',
  'Kuis Aljabar Dasar',
  'Kuis untuk menguji pemahaman tentang aljabar dasar',
  600,
  true,
  NOW()
);

-- Insert quiz questions
INSERT INTO questions (id, quiz_id, question_text, options, correct_answer, order_index)
VALUES 
  (
    'question_001',
    'quiz_001',
    'Berapa hasil dari 2x + 3 jika x = 5?',
    '["10", "13", "11", "15"]',
    '13',
    0
  ),
  (
    'question_002',
    'quiz_001',
    'Sederhanakan: 3x + 2x',
    '["5x", "6x", "5x²", "x⁵"]',
    '5x',
    1
  ),
  (
    'question_003',
    'quiz_001',
    'Berapa nilai x jika 2x = 10?',
    '["2", "5", "10", "20"]',
    '5',
    2
  );

-- ============================================
-- INSERT TEST NOTES
-- ============================================

INSERT INTO notes (id, user_id, title, content, created_at, updated_at)
VALUES 
  (
    'note_teacher_001',
    'teacher_001',
    'Rencana Mengajar Minggu Ini',
    'Materi yang akan diajarkan: Aljabar dasar, Persamaan linear, Grafik fungsi',
    NOW(),
    NOW()
  ),
  (
    'note_student_001',
    'student_001',
    'Catatan Matematika',
    'Rumus: 2x + 3 = y, x = variabel bebas, y = variabel terikat',
    NOW(),
    NOW()
  );

-- ============================================
-- INSERT TEST TODOS
-- ============================================

INSERT INTO todos (id, user_id, task, completed, created_at)
VALUES 
  (
    'todo_teacher_001',
    'teacher_001',
    'Buat materi tentang persamaan kuadrat',
    false,
    NOW()
  ),
  (
    'todo_teacher_002',
    'teacher_001',
    'Periksa hasil kuis siswa',
    false,
    NOW()
  ),
  (
    'todo_student_001',
    'student_001',
    'Kerjakan kuis aljabar dasar',
    false,
    NOW()
  ),
  (
    'todo_student_002',
    'student_001',
    'Baca materi tentang fungsi linear',
    false,
    NOW()
  );

-- ============================================
-- INSERT TEST NOTIFICATIONS
-- ============================================

INSERT INTO notifications (id, user_id, title, message, type, is_read, created_at)
VALUES 
  (
    'notif_teacher_001',
    'teacher_001',
    'Siswa Baru Bergabung',
    'Eka Yunizar telah bergabung ke kelas Matematika 10A',
    'info',
    false,
    NOW()
  ),
  (
    'notif_student_001',
    'student_001',
    'Materi Baru Tersedia',
    'Materi "Pengenalan Aljabar Linear" telah dipublikasikan',
    'info',
    false,
    NOW()
  ),
  (
    'notif_student_001_2',
    'student_001',
    'Kuis Baru Tersedia',
    'Kuis "Aljabar Dasar" telah dibuat dan siap dikerjakan',
    'quiz',
    false,
    NOW()
  );

-- ============================================
-- VERIFY DATA BERHASIL RESTORE
-- ============================================

SELECT '✅ USERS' as status, COUNT(*) as count FROM users;
SELECT '✅ CLASSES' as status, COUNT(*) as count FROM classes;
SELECT '✅ CLASS_STUDENTS' as status, COUNT(*) as count FROM class_students;
SELECT '✅ MATERIALS' as status, COUNT(*) as count FROM materials;
SELECT '✅ QUIZZES' as status, COUNT(*) as count FROM quizzes;
SELECT '✅ QUESTIONS' as status, COUNT(*) as count FROM questions;
SELECT '✅ NOTES' as status, COUNT(*) as count FROM notes;
SELECT '✅ TODOS' as status, COUNT(*) as count FROM todos;
SELECT '✅ NOTIFICATIONS' as status, COUNT(*) as count FROM notifications;

-- ============================================
-- DONE! ✅ DATA BERHASIL DI-RESTORE
-- ============================================
-- Akun yang bisa digunakan sekarang:
--
-- GURU:
--   Email: guru@queez.com
--   Password: password123
--
-- MURID:
--   Email: murid@queez.com
--   Password: password123
--
--   Email: murid2@queez.com
--   Password: password123
-- ============================================
