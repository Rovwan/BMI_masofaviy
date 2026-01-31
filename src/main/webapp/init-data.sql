-- Insert admin user
INSERT INTO users (first_name, last_name, email, password, role, created_at)
VALUES ('Admin', 'User', 'admin@elearning.uz', 'admin123', 'ADMIN', NOW());

-- Insert sample teacher
INSERT INTO users (first_name, last_name, email, password, role, created_at)
VALUES ('Ali', 'Valiyev', 'ali@elearning.uz', 'teacher123', 'TEACHER', NOW());

-- Insert sample student
INSERT INTO users (first_name, last_name, email, password, role, created_at)
VALUES ('Hasan', 'Husanov', 'hasan@elearning.uz', 'student123', 'STUDENT', NOW());

-- Insert sample categories
INSERT INTO courses (title, description, price, category, teacher_id, status, created_at)
VALUES
    ('Java Dasturlash Asoslari', 'Java dasturlash tilini noldan o''rganing', 49.99, 'Dasturlash', 2, 'APPROVED', NOW()),
    ('Web Dizayn', 'Zamonaviy web saytlar yaratish', 39.99, 'Dizayn', 2, 'APPROVED', NOW()),
    ('Ingliz Tili', 'Ingliz tilini o''rganish kursi', 29.99, 'Til', 2, 'PENDING', NOW());