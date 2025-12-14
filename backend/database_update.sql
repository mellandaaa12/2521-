-- UPDATE DATABASE untuk Teacher Dashboard
-- Tambahkan tabel-tabel yang diperlukan

-- Table: courses (untuk course/materi yang dibuat guru)
CREATE TABLE IF NOT EXISTS courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    subject VARCHAR(100),
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (teacher_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_teacher_id (teacher_id),
    INDEX idx_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: course_enrollments (siswa yang mengikuti course)
CREATE TABLE IF NOT EXISTS course_enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    student_id INT NOT NULL,
    enrolled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_enrollment (course_id, student_id),
    INDEX idx_course_id (course_id),
    INDEX idx_student_id (student_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: course_progress (progress siswa di course)
CREATE TABLE IF NOT EXISTS course_progress (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    student_id INT NOT NULL,
    completion_percentage DECIMAL(5,2) DEFAULT 0,
    last_accessed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_progress (course_id, student_id),
    INDEX idx_course_id (course_id),
    INDEX idx_student_id (student_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: course_reviews (rating dan review dari siswa)
CREATE TABLE IF NOT EXISTS course_reviews (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    student_id INT NOT NULL,
    rating DECIMAL(2,1) CHECK (rating >= 0 AND rating <= 5),
    review_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_review (course_id, student_id),
    INDEX idx_course_id (course_id),
    INDEX idx_student_id (student_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: assignments (tugas yang dibuat guru)
CREATE TABLE IF NOT EXISTS assignments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_id INT NOT NULL,
    course_id INT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATETIME,
    max_points INT DEFAULT 100,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (teacher_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE SET NULL,
    INDEX idx_teacher_id (teacher_id),
    INDEX idx_course_id (course_id),
    INDEX idx_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: assignment_submissions (submission tugas dari siswa)
CREATE TABLE IF NOT EXISTS assignment_submissions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    assignment_id INT NOT NULL,
    student_id INT NOT NULL,
    submission_text TEXT,
    file_url VARCHAR(500),
    score DECIMAL(5,2),
    feedback TEXT,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    graded_at TIMESTAMP NULL,
    FOREIGN KEY (assignment_id) REFERENCES assignments(id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_assignment_id (assignment_id),
    INDEX idx_student_id (student_id),
    INDEX idx_submitted_at (submitted_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Update table quizzes untuk menambahkan course_id
ALTER TABLE quizzes ADD COLUMN IF NOT EXISTS course_id INT AFTER teacher_id;
ALTER TABLE quizzes ADD FOREIGN KEY IF NOT EXISTS (course_id) REFERENCES courses(id) ON DELETE SET NULL;
ALTER TABLE quizzes ADD INDEX IF NOT EXISTS idx_course_id (course_id);

-- Insert sample data untuk testing (OPTIONAL - hanya untuk development)
-- Uncomment jika ingin insert sample data

-- INSERT INTO courses (teacher_id, title, subject, description) VALUES
-- (1, 'Struktur Atom dan Tabel Periodik', 'Sains', 'Mempelajari struktur atom dan tabel periodik unsur kimia'),
-- (1, 'Matematika Dasar', 'Matematika', 'Pelajaran matematika dasar untuk pemula');

-- INSERT INTO course_enrollments (course_id, student_id) VALUES
-- (1, 2), (1, 3), (1, 4),
-- (2, 2), (2, 5);

-- INSERT INTO course_progress (course_id, student_id, completion_percentage) VALUES
-- (1, 2, 75.5),
-- (1, 3, 100),
-- (2, 2, 45.0);

-- INSERT INTO course_reviews (course_id, student_id, rating, review_text) VALUES
-- (1, 2, 4.5, 'Sangat membantu!'),
-- (1, 3, 4.0, 'Materi lengkap'),
-- (2, 2, 3.5, 'Bagus');

-- INSERT INTO assignments (teacher_id, course_id, title, description, due_date) VALUES
-- (1, 1, 'Tugas 1: Struktur Atom', 'Jelaskan struktur atom dan bagian-bagiannya', DATE_ADD(NOW(), INTERVAL 7 DAY)),
-- (1, 2, 'Latihan Aljabar', 'Kerjakan soal aljabar di halaman 45-50', DATE_ADD(NOW(), INTERVAL 5 DAY));
