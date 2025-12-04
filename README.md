# Library SQL Database Project

This repository contains a structured SQL project that models a simple Library Management System.  
The project includes a full database schema, sample data, and a set of basic and advanced SQL queries.

## Project Structure

scripts/
├── 01_schema.sql
├── 02_data.sql
├── 03_queries_basic.sql
└── 04_queries_advanced.sql
README.md

markdown
Copiază codul

## Description

The database models the following entities:

- **Authors**
- **Books**
- **Members**
- **Borrow Log**

The schema includes:
- primary and foreign keys
- ON DELETE CASCADE rules
- basic indexing
- normalized relationships (1-to-many)

### Contents

**01_schema.sql**  
Defines the database structure:
- table creation
- constraints
- indexes

**02_data.sql**  
Provides insert statements with sample data for testing.

**03_queries_basic.sql**  
Contains introductory SQL queries:
- joins
- grouping
- simple analytics

**04_queries_advanced.sql**  
Contains more advanced SQL examples:
- window functions
- ranking queries
- aggregate analysis

