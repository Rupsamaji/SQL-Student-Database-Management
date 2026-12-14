# SQL Student Database Management

A practical MySQL 8 learning project for managing students, courses, and enrollments. It includes a normalized relational schema, sample data, and queries covering common SQL operations.

## Features
- Create a database with related tables
- Define primary keys, foreign keys, and constraints
- Insert, update, and delete records
- Retrieve records using filtering and sorting
- Use aggregate functions and GROUP BY
- Join students, courses, and enrollments
- Run subqueries

## Technologies
- MySQL 8.0+
- MySQL Workbench or MySQL command-line client

## Project structure
```
SQL-Student-Database-Management/
├── database/
│   └── schema_and_sample_data.sql
├── queries/
│   └── practice_queries.sql
└── README.md
```

## Run the project
1. Install MySQL 8.0+ and open MySQL Workbench.
2. Open `database/schema_and_sample_data.sql`.
3. Execute the script to create the database and insert sample records.
4. Open and execute `queries/practice_queries.sql` to practise the queries.

## Database design
- **students**: student details
- **courses**: available courses
- **enrollments**: links students to courses and stores enrollment date and marks

The enrollment table resolves the many-to-many relationship between students and courses.

## Query topics
SELECT, WHERE, ORDER BY, DISTINCT, INSERT, UPDATE, DELETE, INNER JOIN, LEFT JOIN, GROUP BY, HAVING, aggregate functions, and subqueries.

## Author
Rupsa Maji
