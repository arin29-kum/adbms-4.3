
DROP TABLE IF EXISTS StudentEnrollments;

CREATE TABLE StudentEnrollments (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    course_id VARCHAR(10),
    enrollment_date DATE
);

INSERT INTO StudentEnrollments (student_id, student_name, course_id, enrollment_date)
VALUES 
(1, 'Ashish', 'CSE101', '2024-06-01'),
(2, 'Smaran', 'CSE102', '2024-06-01'),
(3, 'Vaibhav', 'CSE103', '2024-06-01');


-- Part A: Simulating Deadlock

-- Open Session 1 (User A):
START TRANSACTION;
UPDATE StudentEnrollments
SET course_id = 'CSE201'
WHERE student_id = 1;

UPDATE StudentEnrollments
SET course_id = 'CSE202'
WHERE student_id = 2;

-- Open Session 2 (User B):
START TRANSACTION;
UPDATE StudentEnrollments
SET course_id = 'CSE301'
WHERE student_id = 2;

UPDATE StudentEnrollments
SET course_id = 'CSE302'
WHERE student_id = 1;

-- Part B: MVCC Demonstration

SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
START TRANSACTION;
SELECT * FROM StudentEnrollments WHERE student_id = 1;

START TRANSACTION;
UPDATE StudentEnrollments
SET enrollment_date = '2024-07-10'
WHERE student_id = 1;
COMMIT;

SELECT * FROM StudentEnrollments WHERE student_id = 1;
COMMIT;


-- Part C: Locking vs MVCC Comparison

-- Scenario 1: Without MVCC (Using SELECT FOR UPDATE)
START TRANSACTION;
SELECT * FROM StudentEnrollments WHERE student_id = 1 FOR UPDATE;

START TRANSACTION;
UPDATE StudentEnrollments
SET enrollment_date = '2024-08-01'
WHERE student_id = 1;

-- Scenario 2: With MVCC (Normal SELECT)
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
START TRANSACTION;
SELECT * FROM StudentEnrollments WHERE student_id = 1;

START TRANSACTION;
UPDATE StudentEnrollments
SET enrollment_date = '2024-09-01'
WHERE student_id = 1;
COMMIT;
