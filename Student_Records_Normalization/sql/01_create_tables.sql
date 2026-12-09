CREATE TABLE if not exists Address(
Pincode VARCHAR(10) PRIMARY KEY,
City VARCHAR(100) NOT NULL,
Country_Code VARCHAR(5) NOT NULL
);


CREATE TABLE if not exists Department (
Dept_ID VARCHAR(10) PRIMARY KEY,
Dept_Name VARCHAR(100) NOT NULL,
Dept_Building VARCHAR(100),
HOD VARCHAR(100)
);

CREATE TABLE if not exists Student(
Student_ID VARCHAR(10) PRIMARY KEY,
Student_Name VARCHAR(100) NOT NULL,
Student_Email VARCHAR(150) UNIQUE NOT NULL,
Pincode VARCHAR(10),
Dept_ID VARCHAR(10),
CONSTRAINT fk_student_address
FOREIGN KEY (Pincode) REFERENCES Address(Pincode)
ON UPDATE CASCADE ON DELETE SET NULL,
CONSTRAINT fk_student_dept
FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
ON UPDATE CASCADE ON DELETE SET NULL
);


CREATE TABLE if not exists Student_Phone (
Student_ID VARCHAR(10),
Country_Code VARCHAR(5),
Phone_Number VARCHAR(20),
PRIMARY KEY (Student_ID, Country_Code, Phone_Number),
CONSTRAINT fk_phone_student
FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID)
ON UPDATE CASCADE ON DELETE CASCADE
);


CREATE TABLE if not exists Instructor (
Instructor_ID VARCHAR(10) PRIMARY KEY,
Instructor_Name VARCHAR(100) NOT NULL,
Instructor_Office VARCHAR(50),
Dept_ID VARCHAR(10),
CONSTRAINT fk_instructor_dept
FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
ON UPDATE CASCADE ON DELETE SET NULL
);


CREATE TABLE if not exists Course  (
Course_ID VARCHAR(10) PRIMARY KEY,
Course_Name VARCHAR(150) NOT NULL,
Credits INT NOT NULL CHECK (Credits > 0),
Instructor_ID VARCHAR(10),
CONSTRAINT fk_course_instructor
FOREIGN KEY (Instructor_ID) REFERENCES Instructor(Instructor_ID)
ON UPDATE CASCADE ON DELETE SET NULL
);


CREATE TABLE if not exists Enrolled_Courses  (
Student_ID VARCHAR(10),
Course_ID VARCHAR(10),
Grade CHAR(2),
Semester VARCHAR(20) NOT NULL,
PRIMARY KEY (Student_ID, Course_ID),
CONSTRAINT fk_enrolled_student
FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID)
ON UPDATE CASCADE ON DELETE CASCADE,
CONSTRAINT fk_enrolled_course
FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
ON UPDATE CASCADE ON DELETE CASCADE
);