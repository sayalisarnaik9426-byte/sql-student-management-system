-- =====================================================
-- STUDENT MANAGEMENT DATABASE
-- =====================================================

-- =====================================
-- Create Database
-- =====================================

create database StudentManagement;
use StudentManagement;

-- =====================================
-- Create Table
-- =====================================

create table Students ( 
			StudentID int primary key auto_increment,
            Name varchar (25),
            Gender char (1),
            Age int,
            Grade varchar (1),
            Maths_Score int,
            Science_Score int,
            English_score int );
 
-- ======================================
--  Rename Column
-- =====================================
  
alter table Students
rename column English_score TO	English_Score;

-- ========================================
-- Import Excel File For Students Details
-- ========================================

-- =====================================
-- Add More Students in Table
-- =====================================

insert into Students (StudentID, Name, Gender, Age, Grade, Maths_Score, Science_Score, English_Score)
values(1026, 'Abhay', 'M', 15, 'A', 90, 87, 93);

insert into Students (StudentID, Name, Gender, Age, Grade, Maths_Score, Science_Score, English_Score)
values(1027, 'Sayali', 'F', 14, 'B', 80, 87, 75);

insert into Students (StudentID, Name, Gender, Age, Grade, Maths_Score, Science_Score, English_Score)
values(1028, 'Aditi', 'F', 14, 'C', 50, 75, 68);

insert into Students (StudentID, Name, Gender, Age, Grade, Maths_Score, Science_Score, English_Score)
values(1029, 'Pranjali', 'F', 15, 'D', 50, 60, 55);

insert into Students (StudentID, Name, Gender, Age, Grade, Maths_Score, Science_Score, English_Score)
values(1030, 'Abhishek', 'M', 15, 'A', 95, 98, 99);

-- =====================================================
-- QUERIES WITH RESULTS EXPLAINED (SHORT REPORT SECTION)
-- =====================================================

-- Query 1: Show all student details
-- This query retrieves all records from the students table 
-- and displays complete information for every student.


SELECT * from Students;

-- Query 2: Average score in each subject
-- This query calculates the average marks obtained by students 
-- in Maths, Science and English subjects.

select 
ROUND(AVG(Maths_Score),2) AS AVG_Maths,
 ROUND(AVG(Science_Score),2) AS AVG_Science,
 ROUND(AVG(English_Score),2) AS AVG_English
from Students;

-- Query 3: Top performer (highest total score)
-- This query calculates total marks of each student and returns 
-- the student who achieved the highest combined score.

select	
StudentID,
Name,
(Maths_Score + Science_Score + English_Score) as Total_Score
from Students
order by Total_Score desc
limit 1;

-- Query 4: Count students per grade
-- This query groups students by Grade and counts how many students 
-- belong to each grade category.

select
Grade,
count(*) as Students_Count
from Students
group by Grade
order by Grade ASC;

-- Query 5 a : Average score by gender
-- This query calculates the average overall score
-- separately for each gender group.

select
Gender,
round(avg(Maths_Score + Science_Score + English_Score),2) AS AVG_Score
from students
group by Gender;

-- Query 5 b : Average score by gender
-- This query calculates the average overall score (across 3 subjects) 
-- separately for each gender group.

 select Gender,
    ROUND(AVG((Maths_Score+Science_Score+English_Score)/3),2) as SUB_AVG_Score
    from students
    group by Gender;

-- Query 6: Students with Maths score greater than 80
-- This query filters and displays only those students who scored 
-- more than 80 marks in Maths.

select  Name , Maths_Score FROM Students
	where Maths_Score > 80;

-- Query 7: Update a student's grade
-- This query updates the grade of a specific student based on StudentID.

    update Students SET Grade = 'B'
    where StudentID = 1001; 
    
    
   