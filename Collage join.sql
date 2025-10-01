CREATE Table college (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    established_year INT,
    student_count INT  
);

select * from college

INSERT INTO college (id, name, location, established_year, student_count) VALUES
(1, 'Harvard University', 'Cambridge, MA', 1636, 20000),
(2, 'Stanford University', 'Stanford, CA', 1885, 17000),
(3, 'MIT', 'Cambridge, MA', 1861, 11000),
(4, 'University of California, Berkeley', 'Berkeley, CA', 1868, 42000),
(5, 'Princeton University', 'Princeton, NJ', 1746, 8000),
(6, 'Yale University', 'New Haven, CT', 1701, 12000),
(7, 'Columbia University', 'New York, NY', 1754, 33000),
(8, 'University of Chicago', 'Chicago, IL', 1890, 16000),
(9, 'California Institute of Technology', 'Pasadena, CA', 1891, 2200),
(10, 'University of Pennsylvania', 'Philadelphia, PA', 1740, 21000);

create table students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT,
    major VARCHAR(100),
    college_id INT,
    FOREIGN KEY (college_id) REFERENCES college(id)
);

insert into students (student_id, name, age, major, college_id) values
(1, 'Alice Johnson', 20, 'Computer Science', 1),
(2, 'Bob Smith', 22, 'Mechanical Engineering', 2),
(3, 'Charlie Brown', 21, 'Physics', 3),
(4, 'Diana Prince', 23, 'Biology', 4),
(5, 'Ethan Hunt', 24, 'Chemistry', 5),
(6, 'Fiona Gallagher', 22, 'Mathematics', 6),
(7, 'George Martin', 21, 'History', 7),
(8, 'Hannah Baker', 20, 'English Literature', 8),
(9, 'Ian Fleming', 23, 'Political Science', 9),
(10, 'Jane Doe', 22, 'Economics', 10);

select * from students

select * from college as c
 join students as s
on c.id = s.college_id

select * from college as c
inner join students as s
on c.id = s.college_id

select * from college as c
 Left join students as s
on c.id = s.college_id

select * from college as c
 Right join students as s
on c.id = s.college_id

select * from college as c
 Full join students as s
on c.id = s.college_id