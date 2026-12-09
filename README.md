# ETLs & ELTs Repository

This repository contains data engineering projects focusing on **ETL (Extract, Transform, Load)** and **ELT (Extract, Load, Transform)** processes. These projects demonstrate end-to-end data pipeline implementations using Python and tools like PostgreSQL, MongoDB, and Amazon S3.

---

## Projects

### CSV to PostgreSQL ETL
- **Description**: Extracts data from local CSV files, transforms it with pandas, and loads it into a PostgreSQL database.
- **Pipeline Type**: Traditional ETL
- **Technologies**: Python, Pandas, PostgreSQL, psycopg2

### S3 to S3 ELT
- **Description**: Extracts raw CSV files from an S3 bucket, loads them into a different S3 location, and applies transformations afterward.
- **Pipeline Type**: ELT using S3 as staging
- **Technologies**: Python, Boto3, Amazon S3

### Weather API ETL
- **Description**: Extracts forecast and current weather data and loads it into 2 separate collections in MongoDB.
- **Pipeline Type**: ETL using MongoDB and real-time weather API
- **Technologies**: Python, MongoDB

### Data Mining Tasks
- **Description**: Data mining tasks for the Helwan University Data Mining course applying classification and regression.
- **Technologies**: Python, Pandas

### Student Records Normalization & PostgreSQL Pipeline
- **Description**: Takes a denormalized student records dataset (`student_records.csv`)—which packs multiple phone numbers and pipe-delimited course enrollment details into single columns—and loads it into a normalized 7-table PostgreSQL schema.
- **Pipeline Type**: Data Normalization & PostgreSQL ETL
- **Technologies**: Python, PostgreSQL, psycopg2, SQL

#### Project Files
- `to_csv.py` — Writes sample denormalized student records into `student_records.csv`.
- `student_records.csv` — Sample raw dataset containing student, address, department, phone number, and course enrollment fields.
- `sql/01_create_tables.sql` — PostgreSQL DDL script that creates the 7 normalized tables, primary/foreign keys, uniqueness constraints, and check constraints.
- `sql/02_insert_data.sql` — PostgreSQL DML script that populates the normalized tables with sample data using `ON CONFLICT DO NOTHING`.
- `etl_normalize.py` — Python script that connects to PostgreSQL via `psycopg2` and executes `01_create_tables.sql` and `02_insert_data.sql` (`etl_normalize.py` expects `sql/` to sit one directory above the script's location).

#### Normalized Database Schema (7 Tables)
- `Address` — Stores `Pincode` (primary key), `City`, and `Country_Code`.
- `Department` — Stores `Dept_ID` (primary key), `Dept_Name`, `Dept_Building`, and `HOD`.
- `Student` — Stores `Student_ID` (primary key), `Student_Name`, unique `Student_Email`, and foreign keys `Pincode` and `Dept_ID`.
- `Student_Phone` — Stores multi-valued phone numbers per student with a composite primary key `(Student_ID, Country_Code, Phone_Number)`.
- `Instructor` — Stores `Instructor_ID` (primary key), `Instructor_Name`, `Instructor_Office`, and optional `Dept_ID`.
- `Course` — Stores `Course_ID` (primary key), `Course_Name`, positive `Credits` (`CHECK (Credits > 0)`), and `Instructor_ID`.
- `Enrolled_Courses` — Junction table with composite primary key `(Student_ID, Course_ID)` storing `Grade` and `Semester`.

---

## Repository Structure

```text
ETLs&ELTs/
├── CSV_to_Postgresql_ETL/
│   ├── config.py
│   ├── extract.py
│   ├── load.py
│   ├── main.py
│   ├── transform.py
│   └── utils.py
├── S3_to_S3_P1/
│   ├── config.py
│   ├── extract.py
│   ├── load.py
│   ├── main.py
│   └── transform.py
├── Weather_API_ETL/
│   ├── config.py
│   ├── extract.py
│   ├── db_utils.py
│   ├── main.py
│   └── weather_app.log
├── Data_Mining_Tasks/
│   ├── config.py
│   ├── vehicle_accidents_dataset.csv
│   ├── vehicle_accident_analysis.py
│   ├── car_price_dataset.csv
│   └── car_data_processing_regression.py
├── Student_Records_Normalization/
│   ├── src/
│   │   ├── etl_normalize.py
│   ├── data/
│   │   ├── to_csv.py
│   │   ├── student_records.csv
│   └── sql/
│       ├── 01_create_tables.sql
│       └── 02_insert_data.sql
├── utils/
├── shared_utils/
├── README.md
└── requirements.txt
```

---

## Technologies Used
- Python 3.x
- Pandas
- PostgreSQL
- psycopg2
- Amazon S3
- Boto3

---

## Installation

```bash
git clone <repository_url>
cd ETLs&ELTs
pip install -r requirements.txt
```

For the **Student Records Normalization & PostgreSQL Pipeline**, ensure `psycopg2` is installed:
```bash
pip install psycopg2-binary
```
You will also need a running PostgreSQL instance.

---
Weather forecasting ETL: See the Weather_API_ETL directory. you will need to activate your new Weather api and MongoDB credentials in config.py.

## Usage

Each project has its own set of instructions. Please refer to the project-specific directories for details:

- **CSV to PostgreSQL ETL**: See the `CSV_to_Postgresql_ETL` directory. You will need a running PostgreSQL instance and to configure the database connection in `config.py`.
- **S3 to S3 ELT**: See the `S3_to_S3_P1` directory. You will need an AWS account with S3 access and to configure your S3 buckets and credentials in `config.py`.
- **Data Mining Tasks (Regression & Classification)**: See the `Data_Mining_Tasks` directory. Install the dependencies in `../requirements.txt` to run the scripts.
- **Weather Forecasting ETL**: See the `Weather_API_ETL` directory. Activate your Weather API and MongoDB credentials in `config.py`.
- **Student Records Normalization & PostgreSQL Pipeline**:
  1. Generate the sample CSV (optional if `student_records.csv` is already present):
     ```bash
     python to_csv.py
     ```
  2. Ensure a PostgreSQL instance is running and that `sql/` sits one directory above `etl_normalize.py`'s location.
  3. Run `etl_normalize.py` to execute `01_create_tables.sql` and `02_insert_data.sql` and populate the 7 normalized tables:
     ```bash
     python etl_normalize.py
     ```

---

## Authors

- [@AhmadNader319](https://github.com/AhmadNader319) — Ahmed Nader

---
Aspiring Data Engineer | Python & SQL & AWS Enthusiast. Feel free to connect or contribute to the repository!
