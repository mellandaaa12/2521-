-- =====================================================
-- SCRIPT: Create Demo Teacher Account
-- Platform: 2521 Learning Project - Queez
-- Database: MySQL
-- =====================================================

USE queez_db;

-- Hapus demo account lama jika ada
DELETE FROM auth_tokens WHERE user_id IN (SELECT id FROM users WHERE email = 'demo.teacher@queez.com');
DELETE FROM teachers WHERE user_id IN (SELECT id FROM users WHERE email = 'demo.teacher@queez.com');
DELETE FROM users WHERE email = 'demo.teacher@queez.com';

-- Insert demo teacher user
-- Password: teacher123 (hashed with bcrypt)
INSERT INTO users (name, email, password, phone, role, created_at, updated_at) 
VALUES (
    'Mellanda Kurniawati',
    'demo.teacher@queez.com',
    '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', -- password: teacher123
    '081234567890',
    'teacher',
    NOW(),
    NOW()
);

-- Get the inserted user ID
SET @teacher_user_id = LAST_INSERT_ID();

-- Insert teacher details
INSERT INTO teachers (user_id, institution, subject, created_at) 
VALUES (
    @teacher_user_id,
    'SMA Negeri 1 Jakarta',
    'Kimia',
    NOW()
);

-- Verify insertion
SELECT 
    u.id,
    u.name,
    u.email,
    u.phone,
    u.role,
    t.institution,
    t.subject
FROM users u
LEFT JOIN teachers t ON u.id = t.user_id
WHERE u.email = 'demo.teacher@queez.com';

-- =====================================================
-- DEMO ACCOUNT CREDENTIALS
-- =====================================================
-- Email: demo.teacher@queez.com
-- Password: teacher123
-- Name: Mellanda Kurniawati
-- Phone: 081234567890
-- Role: teacher
-- Institution: SMA Negeri 1 Jakarta
-- Subject: Kimia
-- =====================================================
