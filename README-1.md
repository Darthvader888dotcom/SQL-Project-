# CIS Department Management System — Database & Semantic Data Modeling

A relational database, XML/semi-structured data, and ontology-based semantic modeling project built around a fictional university CIS (Computer & Information Sciences) department, covering students, staff, courses, modules, and exam records.

> Group coursework (MSc, University of Strathclyde). Published with the consent of all group members. Note: all student and staff records in this repository are fictional data created for the assignment — no real individuals' data is included.

## Overview

This project models a university department's data across three different paradigms:

1. **Relational (SQL)** — a normalized MySQL schema covering students, staff, courses, modules, exam records, and office/admin structures, with full primary/foreign key constraints.
2. **Semi-structured (XML/XQuery)** — representing department data as XML documents and querying it with XQuery.
3. **Semantic (OWL/SPARQL)** — an ontology describing the same domain (students, staff, courses, modules) with relationships and querying it via SPARQL.

The goal was to compare how the same real-world domain — a university department's people, courses, and records — is represented and queried differently across relational, document-based, and semantic data models.

## Database Schema

Core entities:

| Table | Description |
|---|---|
| `Student` | Student records with registration number, department, and assigned supervisor |
| `Cis_Employee` | Staff records (academic and admin) with office assignment |
| `Academic_Role` / `Admin_Role` | Role-specific details for staff members |
| `Cis_Course` | Courses offered (undergraduate/postgraduate) |
| `Module` | Individual modules with credits, pass marks, and module lead |
| `Course_Module` | Many-to-many mapping of courses to modules |
| `Exam_Record` | Student exam results by module, semester, and year |
| `Student_Course_Registration` | Which students are registered on which courses |
| `cis_office` | Office/room allocations for staff |
| `Project_Module` | Staff supervising the final-year project module |

The schema enforces referential integrity throughout via foreign key constraints (e.g. a student's exam record can't reference a module that doesn't exist).

## Files

```
.
├── CIS_Department_Coursework.pdf   # Full write-up: ERD, SQL, XML/DTD/XQuery, OWL ontology/SPARQL
├── cis_department_schema.sql       # Full schema + sample data (CREATE TABLE, INSERT, constraints)
├── sample_queries.sql              # Example SQL queries against the schema
└── README.md
```

`CIS_Department_Coursework.pdf` is the full report and includes:
- The entity-relationship diagram
- SQL table definitions, sample data, and 5 annotated queries with results
- The XML tree structure, DTD with explanation, and 5 XQuery queries with results
- The OWL ontology diagram, object/data properties, instances, and 5 SPARQL queries with results
- A short discussion of the extra inferential knowledge the ontology enables (e.g. deriving pass/fail from mark + pass-mark data properties)

## Example Queries

The `sample_queries.sql` file includes queries such as:
- All students and their names
- All courses and their type (UG/PG)
- Students joined with the courses they're registered on
- Modules joined with the staff member teaching them
- Students joined with their assigned academic/admin supervisor

## Tech Stack

- MySQL (schema, constraints, sample data — originally exported via phpMyAdmin)
- XML / XQuery (semi-structured modeling)
- OWL / SPARQL (ontology and semantic querying)

## Setup

To load the schema into a local MySQL instance:

```bash
mysql -u your_username -p your_database_name < cis_department_schema.sql
```

Then run any of the example queries in `sample_queries.sql` against it.

## License

This project is shared for portfolio and educational purposes.
