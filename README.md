# PostgreSQL Schema for User PDFusion App

This project contains SQL schema and setup scripts for a PostgreSQL database designed to store basic user information and questionnaire responses in a structured and scalable way.

## 📦 Project Structure

sql/
├── users.sql                     # Defines the Users table
├── questionnaire.sql            # Defines the Questionnaire table with JSONB responses
├── seed_data.sql                # Inserts sample data into both tables

scripts/
└── setup.sh                     # Bash script to initialize the schema on a PostgreSQL database

.env.example                     # Example environment file for database connection
README.md                        # Project documentation
.gitignore                       # Git ignore rules

## 🧠 Schema Overview

### users Table
Stores basic user information:
- user_id: Auto-generated primary key
- user_entered_id: User-provided ID in format pdfn:<integer>
- name: Full name
- age: Non-negative integer
- date_created: Timestamp user was created
- date_modified: Timestamp of latest modification to user data

### questionnaire Table
Stores form responses as a JSONB object:
- response_id: Auto-generated primary key
- user_id: Foreign key referencing users(user_id)
- responses: JSONB object containing all answers
- date_created: Timestamp questionnaire form was initially submitted
- date_modified: Timestamp of latest modification to questionnaire form data

## 🚀 Setup Instructions

1. Clone the repository:
   git clone https://github.com/pdfusion/PDFusion_BE.git
   cd PDFusion_BE

2. Create a .env file based on .env.example:
   cp .env.example .env

3. Add your PostgreSQL connection string to .env:
   DATABASE_URL=postgres://username:password@host:port/dbname

4. Run the setup script:
   source .env
   ./scripts/setup.sh $DATABASE_URL

5. (Optional) Seed the database with sample data:
   psql $DATABASE_URL -f sql/seed_data.sql

## 🛡️ Notes

- The ON DELETE CASCADE constraint ensures that deleting a user will automatically remove their associated questionnaire responses.
- The responses field uses PostgreSQL's JSONB type for flexible and efficient storage of form data.

## 📬 Contact

For questions or contributions, feel free to open an issue.
