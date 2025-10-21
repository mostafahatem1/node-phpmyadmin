-- 1.  Add gender column for the student table. It holds two value (male or female).
ALTER TABLE Student
  ADD COLUMN gender VARCHAR(6) CHECK (gender IN ('male','female')),
  ADD COLUMN birthdate DATE;

-- 3.  Delete the name column and replace it with two colums first name and last name.
ALTER TABLE Student
  ADD COLUMN first_name VARCHAR(100),
  ADD COLUMN last_name VARCHAR(100);

UPDATE Student
SET first_name = SPLIT_PART(name, ' ', 1),
    last_name = SPLIT_PART(name, ' ', 2);

ALTER TABLE Student DROP COLUMN name;

-- 4. Delete the address and email column and replace it with contact info (Address, email) 
--as object Data type.
ALTER TABLE Student
  ADD COLUMN contact_info JSON;

UPDATE Student
SET contact_info = json_object('address', address, 'email', email);

ALTER TABLE Student DROP COLUMN address;
ALTER TABLE Student DROP COLUMN email;

-- 5. Add foreign key constrains in Your Tables with options on delete cascaded .
ALTER TABLE Phone
  ADD CONSTRAINT fk_phone_student
  FOREIGN KEY (student_id) REFERENCES Student(student_id) ON DELETE CASCADE;

ALTER TABLE Student_Subject
  ADD CONSTRAINT fk_ss_student
  FOREIGN KEY (student_id) REFERENCES Student(student_id) ON DELETE CASCADE,
  ADD CONSTRAINT fk_ss_subject
  FOREIGN KEY (subject_id) REFERENCES Subject(subject_id) ON DELETE CASCADE;

ALTER TABLE Exam
  ADD CONSTRAINT fk_exam_student
  FOREIGN KEY (student_id) REFERENCES Student(student_id) ON DELETE CASCADE,
  ADD CONSTRAINT fk_exam_subject
  FOREIGN KEY (subject_id) REFERENCES Subject(subject_id) ON DELETE CASCADE;

-- 6. Update your information by changing data for (gender, birthdate, first name, last 
--name, contact info).
UPDATE Student SET
    gender = 'male', birthdate = '2000-01-05', first_name='Ahmed', last_name='Ali',
    contact_info = '{"address":"Cairo","email":"ahmed@gmail.com"}'
WHERE student_id = 1;
UPDATE Student SET
    gender = 'female', birthdate = '1998-05-24', first_name='Mona', last_name='Hassan',
    contact_info = '{"address":"Giza","email":"mona@gmail.com"}'
WHERE student_id = 2;
UPDATE Student SET
    gender = 'male', birthdate = '1995-09-20', first_name='Khaled', last_name='Omar',
    contact_info = '{"address":"Alexandria","email":"khaled@gmail.com"}'
WHERE student_id = 3;
UPDATE Student SET
    gender = 'female', birthdate = '1992-10-11', first_name='Sara', last_name='Nabil',
    contact_info = '{"address":"Mansoura","email":"sara@gmail.com"}'
WHERE student_id = 4;
UPDATE Student SET
    gender = 'male', birthdate = '1988-03-16', first_name='Hassan', last_name='Tamer',
    contact_info = '{"address":"Tanta","email":"hassan@gmail.com"}'
WHERE student_id = 5;

-- 7. Display all students’ information.
SELECT * FROM Student;

-- 8. Display male students only
SELECT * FROM Student WHERE gender='male';

-- 9. Display the number of female students
SELECT COUNT(*) AS female_count FROM Student WHERE gender='female';

-- 10. Students born before 1992-10-01
SELECT * FROM Student WHERE birthdate < '1992-10-01';

-- 11. Male students born before 1991-10-01
SELECT * FROM Student WHERE gender='male' AND birthdate < '1991-10-01';

-- 12. Subjects and max score sorted
SELECT name, max_score FROM Subject ORDER BY max_score DESC;

-- 13. Subject with highest max score
SELECT name, max_score FROM Subject WHERE max_score = (SELECT MAX(max_score) FROM Subject);

-- 14. Students’ names begin with A
SELECT first_name, last_name FROM Student WHERE first_name LIKE 'A%';

-- 15. Number of students named “Mohammed”
SELECT COUNT(*) FROM Student WHERE first_name = 'Mohammed';

-- 16. Number of males and females
SELECT gender, COUNT(*) AS count FROM Student GROUP BY gender;

-- 17. Repeated first names occurring >2 times
SELECT first_name, COUNT(*) AS cnt FROM Student GROUP BY first_name HAVING COUNT(*) > 2;

-- 18. Students’ names, score and subject name
SELECT s.first_name, s.last_name, e.score, sub.name AS subject_name
FROM Exam e
JOIN Student s ON e.student_id = s.student_id
JOIN Subject sub ON e.subject_id = sub.subject_id;

-- 19. Delete students whose score < 50 in a particular subject exam
DELETE FROM Student
WHERE student_id IN (
  SELECT e.student_id FROM Exam e WHERE e.score < 50 AND e.subject_id = [Subject_ID_To_Delete_IfScoreLow]
);
