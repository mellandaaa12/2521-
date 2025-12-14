-- =============================================
-- NOTIFICATIONS TABLE & DEMO DATA
-- For Teacher Notification System
-- =============================================

-- Create notifications table
CREATE TABLE IF NOT EXISTS `notifications` (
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
  KEY `course_id` (`course_id`),
  CONSTRAINT `fk_notif_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_notif_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_notif_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Clear existing notifications
TRUNCATE TABLE `notifications`;

-- =============================================
-- DEMO DATA FOR TEACHER NOTIFICATIONS
-- Teacher: Mellanda Kurniawati (ID: 2)
-- Students: Yoon Jaehyuk, Siti Nur Haliza, etc.
-- =============================================

-- Insert demo notifications
INSERT INTO `notifications` (`teacher_id`, `student_id`, `course_id`, `assignment_id`, `type`, `title`, `message`, `is_read`, `created_at`) VALUES
-- Recent notifications (today)
(2, 3, 1, 1, 'assignment_completed', 'Siti Nur Haliza telah menyelesaikan tugas', 'Siti Nur Haliza telah menyelesaikan tugas Tabel Periodik dari Kimia Dasar', 0, NOW() - INTERVAL 2 HOUR),
(2, 3, 1, 2, 'assignment_submitted', 'Siti Nur telah mengumpulkan tugas', 'Siti Nur telah mengumpulkan tugas Soal Latihan Bab 2 dari Kimia Dasar', 0, NOW() - INTERVAL 4 HOUR),

-- Yesterday
(2, 3, 2, 3, 'assignment_completed', 'Rani Nur telah menyelesaikan tugas Materi 1', 'Rani Nur telah menyelesaikan tugas dari Matematika Lanjut', 0, NOW() - INTERVAL 1 DAY - INTERVAL 3 HOUR),
(2, 3, 1, NULL, 'course_enrolled', 'Siswa baru bergabung', 'Ahmad Rizki telah bergabung ke course Kimia Dasar', 0, NOW() - INTERVAL 1 DAY - INTERVAL 5 HOUR),

-- This week
(2, 3, 2, 4, 'assignment_submitted', 'Tugas baru dikumpulkan', 'Budi Santoso telah mengumpulkan tugas Operasi Aritmatika dari Matematika Lanjut', 0, NOW() - INTERVAL 2 DAY),
(2, 3, 1, NULL, 'course_activity', 'Aktivitas siswa', 'Dewi Lestari telah menyelesaikan 5 materi di Kimia Dasar', 0, NOW() - INTERVAL 3 DAY),
(2, 3, 2, NULL, 'course_enrolled', 'Siswa baru bergabung', 'Fajar Nugroho telah bergabung ke course Matematika Lanjut', 0, NOW() - INTERVAL 3 DAY),
(2, 3, 1, 1, 'assignment_completed', 'Tugas diselesaikan tepat waktu', 'Gita Permata telah menyelesaikan tugas Tabel Periodik sebelum deadline', 0, NOW() - INTERVAL 4 DAY),

-- Older notifications
(2, 3, 2, NULL, 'course_activity', 'Pencapaian siswa', 'Hendra Wijaya mencapai 90% progress di Matematika Lanjut', 1, NOW() - INTERVAL 5 DAY),
(2, 3, 1, 2, 'assignment_submitted', 'Tugas dikumpulkan', 'Indah Sari telah mengumpulkan tugas Soal Latihan Bab 2', 1, NOW() - INTERVAL 6 DAY),
(2, 3, 2, NULL, 'course_enrolled', 'Siswa baru', 'Joko Susilo telah bergabung ke course Matematika Lanjut', 1, NOW() - INTERVAL 7 DAY),
(2, 3, 1, NULL, 'course_activity', 'Aktivitas belajar', 'Kartika Putri telah menyelesaikan quiz dengan score 95', 1, NOW() - INTERVAL 8 DAY);

-- =============================================
-- VERIFY DATA
-- =============================================
SELECT 
    n.id,
    n.type,
    n.title,
    n.message,
    n.is_read,
    s.name as student_name,
    c.title as course_title,
    DATE_FORMAT(n.created_at, '%d %b %Y %H:%i') as created_date
FROM notifications n
LEFT JOIN users s ON n.student_id = s.id
LEFT JOIN courses c ON n.course_id = c.id
WHERE n.teacher_id = 2
ORDER BY n.created_at DESC;

-- Count unread notifications
SELECT COUNT(*) as unread_count 
FROM notifications 
WHERE teacher_id = 2 AND is_read = 0;
