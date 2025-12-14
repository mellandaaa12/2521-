-- =============================================
-- SIMPLE IMPORT - NOTIFICATIONS ONLY
-- Copy-paste this entire file to phpMyAdmin SQL tab
-- =============================================

USE queez_learning;

-- Drop table if exists (untuk clean import)
DROP TABLE IF EXISTS `notifications`;

-- Create notifications table
CREATE TABLE `notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `teacher_id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `course_id` int(11) DEFAULT NULL,
  `assignment_id` int(11) DEFAULT NULL,
  `type` varchar(50) NOT NULL COMMENT 'assignment_submitted, assignment_completed, etc',
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `teacher_id` (`teacher_id`),
  KEY `student_id` (`student_id`),
  KEY `course_id` (`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert demo data (12 notifications)
INSERT INTO `notifications` (`teacher_id`, `student_id`, `course_id`, `assignment_id`, `type`, `title`, `message`, `is_read`, `created_at`) VALUES
(2, 3, 1, 1, 'assignment_completed', 'Siti Nur Haliza telah menyelesaikan tugas', 'Siti Nur Haliza telah menyelesaikan tugas Tabel Periodik dari Kimia Dasar', 0, DATE_SUB(NOW(), INTERVAL 2 HOUR)),
(2, 3, 1, 2, 'assignment_submitted', 'Siti Nur telah mengumpulkan tugas', 'Siti Nur telah mengumpulkan tugas Soal Latihan Bab 2 dari Kimia Dasar', 0, DATE_SUB(NOW(), INTERVAL 4 HOUR)),
(2, 3, 2, 3, 'assignment_completed', 'Rani Nur telah menyelesaikan tugas Materi 1', 'Rani Nur telah menyelesaikan tugas dari Matematika Lanjut', 0, DATE_SUB(NOW(), INTERVAL 1 DAY + INTERVAL 3 HOUR)),
(2, 3, 1, NULL, 'course_enrolled', 'Siswa baru bergabung', 'Ahmad Rizki telah bergabung ke course Kimia Dasar', 0, DATE_SUB(NOW(), INTERVAL 1 DAY + INTERVAL 5 HOUR)),
(2, 3, 2, 4, 'assignment_submitted', 'Tugas baru dikumpulkan', 'Budi Santoso telah mengumpulkan tugas Operasi Aritmatika dari Matematika Lanjut', 0, DATE_SUB(NOW(), INTERVAL 2 DAY)),
(2, 3, 1, NULL, 'course_activity', 'Aktivitas siswa', 'Dewi Lestari telah menyelesaikan 5 materi di Kimia Dasar', 0, DATE_SUB(NOW(), INTERVAL 3 DAY)),
(2, 3, 2, NULL, 'course_enrolled', 'Siswa baru bergabung', 'Fajar Nugroho telah bergabung ke course Matematika Lanjut', 0, DATE_SUB(NOW(), INTERVAL 3 DAY)),
(2, 3, 1, 1, 'assignment_completed', 'Tugas diselesaikan tepat waktu', 'Gita Permata telah menyelesaikan tugas Tabel Periodik sebelum deadline', 0, DATE_SUB(NOW(), INTERVAL 4 DAY)),
(2, 3, 2, NULL, 'course_activity', 'Pencapaian siswa', 'Hendra Wijaya mencapai 90% progress di Matematika Lanjut', 1, DATE_SUB(NOW(), INTERVAL 5 DAY)),
(2, 3, 1, 2, 'assignment_submitted', 'Tugas dikumpulkan', 'Indah Sari telah mengumpulkan tugas Soal Latihan Bab 2', 1, DATE_SUB(NOW(), INTERVAL 6 DAY)),
(2, 3, 2, NULL, 'course_enrolled', 'Siswa baru', 'Joko Susilo telah bergabung ke course Matematika Lanjut', 1, DATE_SUB(NOW(), INTERVAL 7 DAY)),
(2, 3, 1, NULL, 'course_activity', 'Aktivitas belajar', 'Kartika Putri telah menyelesaikan quiz dengan score 95', 1, DATE_SUB(NOW(), INTERVAL 8 DAY));

-- Verify import
SELECT 
    COUNT(*) as total_notifications,
    SUM(CASE WHEN is_read = 0 THEN 1 ELSE 0 END) as unread_count,
    SUM(CASE WHEN is_read = 1 THEN 1 ELSE 0 END) as read_count
FROM notifications 
WHERE teacher_id = 2;

-- Should return:
-- total_notifications: 12
-- unread_count: 8
-- read_count: 4

SELECT 'IMPORT SUCCESS! 12 notifications created for teacher_id = 2' as status;
