-- =====================================================
-- QUICK SETUP: INSERT AKUN GURU DEMO
-- =====================================================
-- Copy-paste langsung ke phpMyAdmin atau MySQL CLI
-- =====================================================

-- Pilih database (sesuaikan dengan nama database Anda)
USE queez_learning;

-- =====================================================
-- INSERT 1 AKUN GURU DEMO
-- =====================================================
-- Email: demo.teacher@queez.com
-- Password: teacher123

-- Hapus dulu jika sudah ada
DELETE FROM users WHERE email = 'demo.teacher@queez.com';

-- Insert akun teacher
INSERT INTO users (name, email, password, role, created_at, updated_at) VALUES
(
    'Mellanda Kurniawati', 
    'demo.teacher@queez.com', 
    '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 
    'teacher', 
    NOW(), 
    NOW()
);

-- Cek hasil
SELECT id, name, email, role, created_at FROM users WHERE email = 'demo.teacher@queez.com';

-- =====================================================
-- SELESAI!
-- =====================================================
-- Login dengan:
-- Email: demo.teacher@queez.com
-- Password: teacher123
-- =====================================================
