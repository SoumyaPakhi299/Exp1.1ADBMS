## 📚 Authors & Books SQL Experiment (Experiment 1.1)

### 🔍 Overview
This folder contains a simple relational database example with two tables: `Authors` and `Books`. The script creates tables, inserts sample records, and demonstrates an `INNER JOIN` to list book titles with their authors and countries.

### 📄 File
- `experiment-1.1adbms.sql`: DDL (tables), DML (sample data), and a sample SELECT query.

### 🗃️ Schema
- ✍️ **Authors**: `author_id` (PK), `name`, `country`
- 📘 **Books**: `book_id` (PK), `title`, `author_id` (FK → `Authors.author_id`)

### 🚀 How to run
- 🐬 **MySQL (CLI / Workbench)**
  - Open the script and execute it, or from MySQL CLI:
```sql
SOURCE path/to/experiment-1.1adbms.sql;
```

- 🐘 **PostgreSQL (psql)**
```bash
psql -U <username> -d <database> -f experiment-1.1adbms.sql
```

- 🧰 **SQL Server (SSMS)**
  - Open `experiment-1.1adbms.sql` in SSMS and run it in an existing database.

Notes 📝:
- The script assumes you are connected to an existing database. Create/select a database first if needed.
- The SQL uses standard types and foreign keys compatible with common RDBMSs; minor syntax adjustments may be required depending on your engine and settings.

### 🧪 Sample data inserted
- Authors: Chetan Bhagat (India), J.K. Rowling (United Kingdom), George R.R. Martin (United States)
- Books: Five Point Someone, Harry Potter and the Philosopher's Stone, A Game of Thrones

### 🔎 Query demonstrated
```sql
SELECT 
    Books.title AS Book_Title,
    Authors.name AS Author_Name,
    Authors.country AS Country
FROM 
    Books
INNER JOIN 
    Authors
ON 
    Books.author_id = Authors.author_id;
```

### 📊 Expected output (example)
| Book_Title                                   | Author_Name            | Country         |
|----------------------------------------------|------------------------|-----------------|
| Five Point Someone                           | Chetan Bhagat          | India           |
| Harry Potter and the Philosopher's Stone     | J.K. Rowling           | United Kingdom  |
| A Game of Thrones                            | George R.R. Martin     | United States   |


