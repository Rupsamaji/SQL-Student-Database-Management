# Oracle Database Student Management Project

This folder contains an Oracle Database implementation of the Student Database Management project.

## Technology
- Oracle Database 19c or later
- Oracle SQL Developer or SQL*Plus
- Oracle SQL (DDL, DML, joins, subqueries, aggregate functions)

## Files
- schema_and_sample_data.sql — creates the STUDENTS, COURSES, and ENROLLMENTS tables, constraints, and sample records.
- practice_queries.sql — demonstrates filtering, sorting, joins, grouping, aggregate functions, and subqueries.

## Run
1. Open Oracle SQL Developer and connect to your Oracle database.
2. Open and run schema_and_sample_data.sql using Run Script (F5).
3. Open and run practice_queries.sql.
4. Review the output in the Script Output or Query Result panel.

The script uses Oracle-compatible syntax, including NUMBER, VARCHAR2, DATE literals, identity columns, and Oracle constraint definitions. Run it in a dedicated learning schema; the setup script drops the three project tables if they already exist.
