import csv

data = """Student_ID,Student_Name,Student_Email,Phone_Numbers,Pincode,City,Dept_ID,Dept_Name,Dept_Building,HOD,Courses_Enrolled
101,Rahul,rahul@uni.edu,"9876543210; 9123456789",326201,Surat,D1,Computer Science,Block A,Dr. Kumar,"C1|DBMS|4|I1|Dr. Kumar|Room 101|Fall-2026|A, C2|Data Structures|3|I2|Dr. Mehta|Room 204|Fall-2026|B"
102,Priya,priya@uni.edu,9988776655,326201,Surat,D1,Computer Science,Block A,Dr. Kumar,"C1|DBMS|4|I1|Dr. Kumar|Room 101|Fall-2026|A"
103,Amit,amit@uni.edu,"9001122334; 9001122335",325456,Pune,D2,Electronics,Block C,Dr. Sharma,""
"""

with open("student_records.csv", "w", newline="", encoding="utf-8") as f:
    f.write(data.strip() + "\n")

print("File saved successfully.")