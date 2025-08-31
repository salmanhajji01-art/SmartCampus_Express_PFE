-- Create database (adjust if needed)
IF DB_ID('smartcampus') IS NULL
    CREATE DATABASE smartcampus;
GO

USE smartcampus;
GO

-- Tables
IF OBJECT_ID('users') IS NOT NULL DROP TABLE users;
IF OBJECT_ID('courses') IS NOT NULL DROP TABLE courses;
IF OBJECT_ID('grades') IS NOT NULL DROP TABLE grades;
IF OBJECT_ID('announcements') IS NOT NULL DROP TABLE announcements;
GO

CREATE TABLE users (
    id INT IDENTITY PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    email NVARCHAR(150) UNIQUE NOT NULL,
    password NVARCHAR(255) NOT NULL, -- express plain text for demo
    role NVARCHAR(20) NOT NULL CHECK (role IN ('admin','professor','student'))
);

CREATE TABLE courses (
    id INT IDENTITY PRIMARY KEY,
    code NVARCHAR(20) NOT NULL,
    title NVARCHAR(150) NOT NULL,
    professor_id INT NULL
);

CREATE TABLE grades (
    id INT IDENTITY PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    grade DECIMAL(5,2) NOT NULL,
    CONSTRAINT FK_grades_student FOREIGN KEY (student_id) REFERENCES users(id),
    CONSTRAINT FK_grades_course FOREIGN KEY (course_id) REFERENCES courses(id)
);

CREATE TABLE announcements (
    id INT IDENTITY PRIMARY KEY,
    title NVARCHAR(150) NOT NULL,
    content NVARCHAR(MAX) NOT NULL,
    created_at DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    updated_at DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);

-- Seed data
INSERT INTO users (name, email, password, role) VALUES
('Admin ENSA', 'admin@ensa.ac.ma', 'admin123', 'admin'),
('Prof Karim', 'karim@ensa.ac.ma', 'prof123', 'professor'),
('Etudiant Sara', 'sara@ensa.ac.ma', 'student123', 'student'),
('Etudiant Yassine', 'yassine@ensa.ac.ma', 'student123', 'student');

INSERT INTO courses (code, title, professor_id) VALUES
('ALG1', 'Algorithmes et Structures de Données', 2),
('BD1', 'Bases de Données', 2),
('WEB1', 'Développement Web', 2);

INSERT INTO grades (student_id, course_id, grade) VALUES
(3, 1, 15.50),
(3, 2, 13.00),
(4, 1, 14.00);

INSERT INTO announcements (title, content) VALUES
('Bienvenue', 'Bienvenue sur SmartCampus Express pour ENSA !'),
('Examens', 'Les examens auront lieu la semaine prochaine.');
GO