

INSERT INTO Student (name, email, address) VALUES
('Ahmed Ali',   'ahmed@gmail.com',  'Cairo'),
('Mona Hassan', 'mona@gmail.com',   'Giza'),
('Khaled Omar', 'khaled@gmail.com', 'Alexandria'),
('Sara Nabil',  'sara@gmail.com',   'Mansoura'),
('Hassan Tamer','hassan@gmail.com', 'Tanta');

INSERT INTO Phone (student_id, phone_number) VALUES
(1, '01012345678'),
(1, '01123456789'),
(2, '01298765432'),
(3, '01567890123'),
(4, '01099887766');

INSERT INTO Subject (name, description, max_score) VALUES
('C',        'Introduction to C programming',     100),
('CPP',      'Advanced C++ programming',          100),
('HTML',     'Basics of Web Design',              100),
('JS',       'JavaScript Programming',            100),
('Database', 'Relational Database Design',        100);

INSERT INTO Student_Subject (student_id, subject_id) VALUES
(1, 1), (1, 2),
(2, 3), (2, 4),
(3, 1), (3, 5),
(4, 3), (4, 4),
(5, 2), (5, 5);

INSERT INTO Exam (student_id, subject_id, exam_date, score) VALUES
(1, 1, '2025-05-10', 85),
(1, 2, '2025-05-15', 90),
(2, 3, '2025-05-12', 80),
(2, 4, '2025-05-18', 88),
(3, 1, '2025-05-11', 75);
