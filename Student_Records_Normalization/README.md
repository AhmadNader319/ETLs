# Student Records Normalization & PostgreSQL Pipeline

This project takes a denormalized student records dataset (`student_records.csv`)—which packs multiple phone numbers and pipe-delimited course enrollment details into single columns—and loads it into a normalized 7-table PostgreSQL schema[cite: 1, 2, 3, 4].

## Project Structure

* `to_csv.py` — Writes sample denormalized student records into `student_records.csv`[cite: 1].
* `student_records.csv` — Sample raw dataset containing student, address, department, phone number, and course enrollment fields.
* `sql/01_create_tables.sql` — PostgreSQL DDL script that creates the 7 normalized tables, primary/foreign keys, uniqueness constraints, and check constraints[cite: 2, 4].
* `sql/02_insert_data.sql` — PostgreSQL DML script that populates the normalized tables with sample data using `ON CONFLICT DO NOTHING`.
* `etl_normalize.py` — Python script that connects to PostgreSQL via `psycopg2` and executes `01_create_tables.sql` and `02_insert_data.sql` (`etl_normalize.py` expects `sql/` to sit one directory above the script's location).

## Database Schema

The pipeline creates the following 7 relational tables[cite: 2, 4]:

* `Address` — Stores `Pincode` (primary key), `City`, and `Country_Code`[cite: 2].
* `Department` — Stores `Dept_ID` (primary key), `Dept_Name`, `Dept_Building`, and `HOD`[cite: 2].
* `Student` — Stores `Student_ID` (primary key), `Student_Name`, unique `Student_Email`, and foreign keys `Pincode` and `Dept_ID`[cite: 2].
* `Student_Phone` — Stores multi-valued phone numbers per student with a composite primary key `(Student_ID, Country_Code, Phone_Number)`[cite: 2, 3].
* `Instructor` — Stores `Instructor_ID` (primary key), `Instructor_Name`, `Instructor_Office`, and optional `Dept_ID`[cite: 2, 3].
* `Course` — Stores `Course_ID` (primary key), `Course_Name`, positive `Credits` (`CHECK (Credits > 0)`), and `Instructor_ID`[cite: 2].
* `Enrolled_Courses` — Junction table with composite primary key `(Student_ID, Course_ID)` storing `Grade` and `Semester`[cite: 2].

## Prerequisites

* Python 3.x with `psycopg2` installed (`pip install psycopg2-binary`)
* A running PostgreSQL instance

## Usage

1. **Generate the sample CSV** (optional if `student_records.csv` is already present)[cite: 1]:
   ```bash
   python to_csv.py