# E-Commerce Relational Database Design (PostgreSQL)

## Overview
This project demonstrates the design and implementation of a normalized relational database using PostgreSQL for a retail sales dataset. The goal was to transform raw CSV data into a structured relational schema, enforce referential integrity, and perform business-focused analytical queries.

## Objectives
- Design a normalized relational database schema
- Implement primary and foreign key constraints
- Import and transform raw CSV data using a staging table
- Write analytical SQL queries to extract business insights
- Improve query performance using indexing

## Database Design
The database was normalized into the following core tables:
- Countries
- ItemTypes
- Orders

Relationships were implemented using foreign keys to ensure referential integrity and eliminate redundancy.

## Data Engineering Process
1. Created staging table for raw CSV import
2. Imported 100,000 records using PostgreSQL COPY command
3. Transformed and inserted cleaned data into normalized tables
4. Converted date fields using TO_TIMESTAMP
5. Validated data integrity

## Business Analysis Queries
The following business questions were answered using SQL:
- What are the top 10 most profitable orders?
- Which regions generate the highest total revenue?
- Which item types have the highest total units sold?

Queries utilized:
- JOIN
- GROUP BY
- ORDER BY
- Aggregate functions (SUM, COUNT)
- LIMIT

## Performance Optimization
Indexes were created on high-usage columns to improve query speed. Query execution times were compared before and after indexing to demonstrate performance improvements.

## Tools Used
- PostgreSQL
- pgAdmin
- SQL (DDL, DML)
- CSV data import

## Key Skills Demonstrated
- Relational database design
- Normalization (3NF principles)
- ETL processes
- Query optimization
- Business analytics using SQL