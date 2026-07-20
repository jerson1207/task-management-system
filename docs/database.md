# Database Design

## Overview

The Task Management System uses PostgreSQL as its primary database.

The database is designed to support project management, task tracking, collaboration, and user authentication.

---

# Database

- PostgreSQL
- Rails Active Record
- Foreign Key Constraints
- Indexed Foreign Keys
- Timestamps on all tables

---

# Naming Conventions

## Tables

- Use plural table names.
- Use snake_case.

Example:

users
projects
tasks

---

## Primary Keys

Every table uses:

id

---

## Foreign Keys

Use the Rails convention:

user_id
project_id
task_id

---

## Timestamps

Every table contains:

created_at
updated_at

---

# Planned Tables

| Table | Purpose |
|--------|---------|
| users | Store user accounts |
| projects | Store projects |
| tasks | Store tasks |
| comments | Task discussions |
| attachments | Uploaded files |
| notifications | User notifications |

---

# Relationships

User

↓

Has Many Projects

↓

Project

↓

Has Many Tasks

↓

Task

↓

Has Many Comments

Example:

User
 └── has_many :projects

Project
 ├── belongs_to :user
 └── has_many :tasks

Task
 ├── belongs_to :project
 └── has_many :comments

Comment
 └── belongs_to :task

---

# Indexing Strategy

Indexes will be added for:

- email
- project_id
- task_id
- user_id

Unique indexes:

- users.email

---

# Data Integrity

The application uses:

- NOT NULL constraints where appropriate.
- Foreign key constraints.
- Model validations.
- Database indexes.

---

# Future Improvements

- Soft Deletes
- UUID Primary Keys
- Full-Text Search
- Database Views
- Materialized Views