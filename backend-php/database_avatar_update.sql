-- =====================================================
-- SCRIPT: Add Avatar Column to Users Table
-- Platform: 2521 Learning Project - Queez
-- Database: MySQL
-- =====================================================

USE queez_db;

-- Add avatar column to users table if not exists
ALTER TABLE users 
ADD COLUMN IF NOT EXISTS avatar VARCHAR(255) DEFAULT NULL AFTER phone;

-- Create uploads directory structure (manual step required)
-- Directory: /backend-php/uploads/avatars/
-- Permissions: 0777 (read, write, execute for all)

-- Index for faster queries
CREATE INDEX IF NOT EXISTS idx_users_avatar ON users(avatar);

SELECT 'Avatar column added successfully!' as message;
