# AI-Powered Hospital Data Management System

## Overview

An AI-powered hospital data management system that combines **Python, MySQL, NLP, and Large Language Models (LLMs)** to allow users to interact with hospital data using natural language.

Instead of manually writing SQL queries, users can enter questions such as:

```text
Show all patients who have appointments today.
```

The system converts the question into an SQL query, validates it, executes it on the hospital database, and returns the result in a readable format.

## Main Features

- Converts natural language questions into SQL queries using an LLM.
- Connects Python with a MySQL hospital database.
- Manages patients, doctors, appointments, medical records, and billing data.
- Uses database schema information to generate relevant SQL queries.
- Validates generated SQL before execution.
- Restricts unsafe database operations for improved security.
- Prevents duplicate appointments using a database trigger.
- Generates user-friendly responses from database results.

## System Workflow

```text
User Question
     |
     v
Natural Language Processing / LLM
     |
     v
NL-to-SQL Conversion
     |
     v
SQL Validation
     |
     v
MySQL Database
     |
     v
Query Result
     |
     v
User-Friendly Answer
```

## Database Schema

The system uses the following main tables:

- **patients** – Stores patient information.
- **doctors** – Stores doctor details.
- **appointments** – Manages patient-doctor appointments.
- **medicalrecords** – Stores diagnoses and prescriptions.
- **billing** – Manages billing and payment information.

## Project Structure

```text
AI_hospital_system/
│
├── ai_query.py
├── answer_generator.py
├── db_connection.py
├── nl_to_sql.py
├── schema.py
├── schema_context.py
├── sql_validator.py
├── requirements.txt
├── test_ai.py
├── test_connection.py
└── test_queries.py
```

## Technologies Used

- Python
- MySQL
- Natural Language Processing (NLP)
- Large Language Models (LLMs)
- Groq API
- SQL
- Git & GitHub

## Security

- API keys are stored using environment variables and are not committed to GitHub.
- Generated SQL queries are validated before execution.
- Database access can be restricted to read-only operations for safer AI-generated queries.

## Example

**User Question:**

```text
Show all doctors in the Cardiology department.
```

**Generated SQL:**

```sql
SELECT * FROM doctors
WHERE specialization = 'Cardiology';
```

The query is validated and executed against the MySQL database, and the result is returned to the user in a readable format.

## Future Improvements

- Develop a web-based user interface.
- Add conversational context for follow-up questions.
- Improve handling of complex natural-language queries.
- Deploy the application and database to cloud infrastructure.

## Author

**Gilta Rani V**  
Francis Xavier Engineering College