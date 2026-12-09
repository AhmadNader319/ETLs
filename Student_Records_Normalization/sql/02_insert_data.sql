INSERT INTO Address (Pincode, City, Country_Code) VALUES
    ('326201', 'Surat', '+91'),
    ('325456', 'Pune', '+91')
ON CONFLICT (Pincode) DO NOTHING;

INSERT INTO Department (Dept_ID, Dept_Name, Dept_Building, HOD) VALUES
    ('D1', 'Computer Science', 'Block A', 'Dr. Kumar'),
    ('D2', 'Electronics', 'Block C', 'Dr. Sharma')
ON CONFLICT (Dept_ID) DO NOTHING;


INSERT INTO Student (Student_ID, Student_Name, Student_Email, Pincode, Dept_ID) VALUES
    ('101', 'Rahul', 'rahul@uni.edu', '326201', 'D1'),
    ('102', 'Priya', 'priya@uni.edu', '326201', 'D1'),
    ('103', 'Amit', 'amit@uni.edu', '325456', 'D2')
ON CONFLICT (Student_ID) DO NOTHING;


INSERT INTO Student_Phone (Student_ID, Country_Code, Phone_Number) VALUES
    ('101', '+91', '9876543210'),
    ('101', '+91', '9123456789'),
    ('102', '+91', '9988776655'),
    ('103', '+91', '9001122334'),
    ('103', '+91', '9001122335')
ON CONFLICT (Student_ID, Country_Code, Phone_Number) DO NOTHING;


INSERT INTO Instructor (Instructor_ID, Instructor_Name, Instructor_Office, Dept_ID) VALUES
    ('I1', 'Dr. Kumar', 'Room 101', NULL),
    ('I2', 'Dr. Mehta', 'Room 204', NULL)
ON CONFLICT (Instructor_ID) DO NOTHING;


INSERT INTO Course (Course_ID, Course_Name, Credits, Instructor_ID) VALUES
    ('C1', 'DBMS', 4, 'I1'),
    ('C2', 'Data Structures', 3, 'I2')
ON CONFLICT (Course_ID) DO NOTHING;

INSERT INTO Enrolled_Courses (Student_ID, Course_ID, Grade, Semester) VALUES
    ('101', 'C1', 'A', 'Fall-2026'),
    ('101', 'C2', 'B', 'Fall-2026'),
    ('102', 'C1', 'A', 'Fall-2026')
ON CONFLICT (Student_ID, Course_ID) DO NOTHING;