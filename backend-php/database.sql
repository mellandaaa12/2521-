-- =============================================
-- QUEEZ LEARNING PLATFORM - DATABASE SETUP
-- =============================================

-- Create Database
CREATE DATABASE IF NOT EXISTS queez_learning;
USE queez_learning;

-- =============================================
-- Table: users
-- Menyimpan data user (student dan teacher)
-- =============================================
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('student', 'teacher') NOT NULL,
    institution VARCHAR(255) NULL,
    level VARCHAR(100) NULL,
    points INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_role (role),
    INDEX idx_points (points)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- Table: quizzes
-- Menyimpan data quiz yang dibuat oleh teacher
-- =============================================
CREATE TABLE quizzes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    teacher_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    quiz_code VARCHAR(10) UNIQUE NOT NULL,
    status ENUM('draft', 'active', 'closed') DEFAULT 'draft',
    time_limit INT DEFAULT 0,
    total_questions INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (teacher_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_quiz_code (quiz_code),
    INDEX idx_teacher_id (teacher_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- Table: questions
-- Menyimpan pertanyaan untuk setiap quiz
-- =============================================
CREATE TABLE questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    quiz_id INT NOT NULL,
    question_text TEXT NOT NULL,
    option_a VARCHAR(500) NOT NULL,
    option_b VARCHAR(500) NOT NULL,
    option_c VARCHAR(500) NOT NULL,
    option_d VARCHAR(500) NOT NULL,
    correct_answer ENUM('A', 'B', 'C', 'D') NOT NULL,
    points INT DEFAULT 10,
    question_order INT DEFAULT 0,
    image_url VARCHAR(500) NULL,
    time_limit INT DEFAULT 30,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE,
    INDEX idx_quiz_id (quiz_id),
    INDEX idx_question_order (question_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- Table: quiz_results
-- Menyimpan hasil quiz yang dikerjakan student
-- =============================================
CREATE TABLE quiz_results (
    id INT AUTO_INCREMENT PRIMARY KEY,
    quiz_id INT NOT NULL,
    student_id INT NOT NULL,
    score DECIMAL(5,2) NOT NULL,
    points_earned INT NOT NULL,
    correct_answers INT DEFAULT 0,
    wrong_answers INT DEFAULT 0,
    time_taken INT DEFAULT 0,
    completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_quiz_student (quiz_id, student_id),
    INDEX idx_student_id (student_id),
    INDEX idx_score (score),
    UNIQUE KEY unique_quiz_student (quiz_id, student_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- Table: quiz_answers
-- Menyimpan jawaban detail setiap pertanyaan
-- =============================================
CREATE TABLE quiz_answers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    result_id INT NOT NULL,
    question_id INT NOT NULL,
    selected_answer ENUM('A', 'B', 'C', 'D') NOT NULL,
    is_correct BOOLEAN DEFAULT FALSE,
    points_earned INT DEFAULT 0,
    time_taken INT DEFAULT 0,
    answered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (result_id) REFERENCES quiz_results(id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE,
    INDEX idx_result_id (result_id),
    INDEX idx_question_id (question_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- Table: achievements
-- Menyimpan achievement yang diraih user
-- =============================================
CREATE TABLE achievements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    achievement_type VARCHAR(100) NOT NULL,
    achievement_name VARCHAR(255) NOT NULL,
    description TEXT,
    points_awarded INT DEFAULT 0,
    badge_icon VARCHAR(255) NULL,
    earned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_achievement_type (achievement_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- Table: leaderboard
-- Menyimpan ranking global student
-- =============================================
CREATE TABLE leaderboard (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    total_points INT DEFAULT 0,
    total_quizzes INT DEFAULT 0,
    average_score DECIMAL(5,2) DEFAULT 0,
    rank_position INT DEFAULT 0,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_student (student_id),
    INDEX idx_total_points (total_points),
    INDEX idx_rank_position (rank_position)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- Table: notifications
-- Menyimpan notifikasi untuk user
-- =============================================
CREATE TABLE notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    type ENUM('info', 'success', 'warning', 'achievement') DEFAULT 'info',
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_is_read (is_read),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- SAMPLE DATA FOR TESTING
-- =============================================

-- Insert sample teacher
INSERT INTO users (name, email, password, role, institution, level, points) VALUES
('Prof. Ahmad', 'teacher@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'teacher', 'SMA Negeri 1', 'High School', 0),
('Bu Siti', 'siti@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'teacher', 'SMA Negeri 1', 'High School', 0);
-- Password untuk kedua akun di atas adalah: password

-- Insert sample students
INSERT INTO users (name, email, password, role, institution, level, points) VALUES
('Budi Santoso', 'budi@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'student', 'SMA Negeri 1', 'SMA', 150),
('Ani Pratiwi', 'ani@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'student', 'SMA Negeri 1', 'SMA', 200),
('Citra Dewi', 'citra@queez.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'student', 'SMA Negeri 1', 'SMA', 180);
-- Password untuk semua student di atas adalah: password

-- Insert sample quiz
INSERT INTO quizzes (teacher_id, title, description, quiz_code, status, time_limit, total_questions) VALUES
(1, 'Matematika Dasar', 'Quiz tentang operasi matematika dasar', 'MTK001', 'active', 30, 5);

-- Insert sample questions
INSERT INTO questions (quiz_id, question_text, option_a, option_b, option_c, option_d, correct_answer, points, question_order) VALUES
(1, 'Berapakah hasil dari 5 + 3?', '6', '7', '8', '9', 'C', 10, 1),
(1, 'Berapakah hasil dari 10 - 4?', '5', '6', '7', '8', 'B', 10, 2),
(1, 'Berapakah hasil dari 3 x 4?', '10', '11', '12', '13', 'C', 10, 3),
(1, 'Berapakah hasil dari 20 / 5?', '3', '4', '5', '6', 'B', 10, 4),
(1, 'Berapakah hasil dari 2 + (3 x 4)?', '10', '12', '14', '16', 'C', 10, 5);

-- Insert sample leaderboard entries
INSERT INTO leaderboard (student_id, total_points, total_quizzes, average_score, rank_position) VALUES
(4, 200, 5, 85.50, 1),
(5, 180, 4, 82.00, 2),
(3, 150, 3, 78.50, 3);

-- =============================================
-- STORED PROCEDURES
-- =============================================

-- Procedure untuk update leaderboard
DELIMITER $$
CREATE PROCEDURE update_leaderboard()
BEGIN
    -- Update leaderboard dari quiz_results
    INSERT INTO leaderboard (student_id, total_points, total_quizzes, average_score)
    SELECT 
        u.id,
        u.points,
        COUNT(qr.id) as total_quizzes,
        COALESCE(AVG(qr.score), 0) as average_score
    FROM users u
    LEFT JOIN quiz_results qr ON u.id = qr.student_id
    WHERE u.role = 'student'
    GROUP BY u.id
    ON DUPLICATE KEY UPDATE
        total_points = VALUES(total_points),
        total_quizzes = VALUES(total_quizzes),
        average_score = VALUES(average_score);
    
    -- Update ranking
    SET @rank := 0;
    UPDATE leaderboard
    SET rank_position = (@rank := @rank + 1)
    ORDER BY total_points DESC, average_score DESC;
END$$
DELIMITER ;

-- =============================================
-- VIEWS
-- =============================================

-- View untuk top students
CREATE VIEW top_students AS
SELECT 
    u.id,
    u.name,
    u.email,
    u.institution,
    u.level,
    u.points,
    l.total_quizzes,
    l.average_score,
    l.rank_position
FROM users u
JOIN leaderboard l ON u.id = l.student_id
WHERE u.role = 'student'
ORDER BY l.rank_position ASC
LIMIT 10;

-- View untuk quiz statistics
CREATE VIEW quiz_statistics AS
SELECT 
    q.id,
    q.title,
    q.quiz_code,
    q.status,
    COUNT(qr.id) as total_attempts,
    COALESCE(AVG(qr.score), 0) as average_score,
    MAX(qr.score) as highest_score,
    MIN(qr.score) as lowest_score
FROM quizzes q
LEFT JOIN quiz_results qr ON q.id = qr.quiz_id
GROUP BY q.id;

-- =============================================
-- SETUP COMPLETE
-- =============================================

SELECT 'Database setup completed successfully!' as status;
