--Scenario 1 — “Who is the Top Student This Semester?”

--Situation
--The Dean wants to award the highest performing student based on average marks across all courses in Fall 2025.

--We need:
--Student name
--Average marks
--Rank

SELECT 
    s.student_name,
    AVG(r.marks) AS Average_Marks,
    RANK() OVER (ORDER BY AVG(r.marks) DESC) AS Rank_Position
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Result r ON e.enrollment_id = r.enrollment_id
WHERE e.semester = 'Fall 2025'
GROUP BY s.student_name;

--Logic:
--Join 3 tables
--Group by student
--Calculate average
--Rank them from highest to lowest



--Scenario 2 — “Which Course Is the Toughest?”

--Situation
--The academic committee believes one course has very low average marks.
--They want to know which course has the lowest class average.

SELECT 
    c.course_name,
    AVG(r.marks) AS Course_Average
FROM Course c
JOIN Enrollment e ON c.course_id = e.course_id
JOIN Result r ON e.enrollment_id = r.enrollment_id
GROUP BY c.course_name
ORDER BY Course_Average ASC;

--Logic:
--Group by course
--Calculate average marks
--Lowest average = toughest course



--Scenario 3 — “Which Teacher Is Handling the Most Students?”

--Situation
--University wants to check teacher workload.

SELECT 
    t.teacher_name,
    COUNT(e.student_id) AS Total_Students
FROM Teacher t
JOIN Course c ON t.teacher_id = c.teacher_id
JOIN Enrollment e ON c.course_id = e.course_id
GROUP BY t.teacher_name
ORDER BY Total_Students DESC;



--Logic:
--Teacher → Course → Enrollment
--Count how many students linked
--Highest number = busiest teacher


--Scenario 4 — “Students Who Haven’t Paid Their Fees”

--Situation
--Finance department wants a defaulter list.

SELECT 
    s.student_name,
    f.amount,
    f.status
FROM Student s
JOIN Fees f ON s.student_id = f.student_id
WHERE f.status = 'Pending';

--Logic:
--Simple filtering using WHERE.

--Scenario 5 — “Students Scoring Above Overall Average”
--Situation
--Scholarship committee wants students who scored above the overall university average marks.
SELECT 
    s.student_name,
    r.marks
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Result r ON e.enrollment_id = r.enrollment_id
WHERE r.marks > (
    SELECT AVG(marks) FROM Result
);


--Scenario 6 — “Generate Complete Academic Report”
--Situation
--Admin wants one report that includes:
--Student, Department, Course, Marks, Teacher
SELECT 
    s.student_name,
    d.department_name,
    c.course_name,
    t.teacher_name,
    r.marks
FROM Student s
JOIN Department d ON s.department_id = d.department_id
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Course c ON e.course_id = c.course_id
JOIN Teacher t ON c.teacher_id = t.teacher_id
JOIN Result r ON e.enrollment_id = r.enrollment_id
ORDER BY s.student_name;

--Scenario 7 — “Create a GPA Summary Table”
--Situation
--University wants a separate summary table for student averages.
SELECT 
    s.student_id,
    s.student_name,
    AVG(r.marks) AS GPA
INTO Student_GPA_Report
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Result r ON e.enrollment_id = r.enrollment_id
GROUP BY s.student_id, s.student_name;
SELECT * FROM Student_GPA_Report;


-- STORED PROCEDURES --> (It’s like a function in programming
--Scenario 8
--Dean wants to check performance of a specific student by ID.
--Instead of writing query each time, we create procedure.
CREATE PROCEDURE GetStudentPerformance
    @StudentID INT
AS
BEGIN
    SELECT 
        s.student_name,
        AVG(r.marks) AS Average_Marks
    FROM Student s
    JOIN Enrollment e ON s.student_id = e.student_id
    JOIN Result r ON e.enrollment_id = r.enrollment_id
    WHERE s.student_id = @StudentID
    GROUP BY s.student_name;
END;
EXEC GetStudentPerformance 1; -- (As we having total three id so we can check also by putting 2/3 as id)


