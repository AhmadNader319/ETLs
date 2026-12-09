import os
from pathlib import Path
import psycopg2


def main():
    base_dir = Path(__file__).resolve().parent.parent
    sql_dir = base_dir / "sql"

    create_file = sql_dir / "01_create_tables.sql"
    insert_file = sql_dir / "02_insert_data.sql"
    
    DATABASE_URL="postgresql://username:password@localhost:5432/your_database"

    with psycopg2.connect(db_url) as conn:
        with conn.cursor() as cur:
            # 1. Create the 7 normalized tables
            cur.execute(create_file.read_text(encoding="utf-8"))
            print("1. Tables created.")

            # 2. Insert sample data from the .sql file
            cur.execute(insert_file.read_text(encoding="utf-8"))
            print("2. Sample data inserted.")

        conn.commit()

    print("\nPipeline completed successfully!")


if __name__ == "__main__":
    main()