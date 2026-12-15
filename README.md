# IntelliLearn AI Database Design

This database coursework models an online learning platform. The 31-table schema covers course content, enrollments, lesson progress, assessments, purchases, subscriptions, and recommendations.

## My contribution

Nguyễn Đức Minh designed the entity–relationship and relational models, wrote the schema, and documented a MariaDB session with example queries, constraints, and triggers. The assignment record lists the work by phase.

| Evidence | What it contains |
| --- | --- |
| [Design report and diagrams](docs/design.pdf) | Requirements, entity–relationship diagram, and relational model |
| [Database schema](database.sql) | 31 table definitions with keys and relationships |
| [MariaDB session](docs/sql.txt) | Original coursework output from MariaDB 10.4.28, including empty results and debugging attempts |
| [Assignment record](docs/work_assignment.pdf) | Deliverables and individual attribution |

## Load the schema

Use a local MariaDB instance and an account with permission to create a database. The commands below use a new database named `intellilearn_portfolio`.

```sh
mariadb -u root -p -e 'CREATE DATABASE intellilearn_portfolio;'
mariadb -u root -p intellilearn_portfolio < database.sql
mariadb -u root -p intellilearn_portfolio -e 'SHOW TABLES;'
```

The schema initializes tables without sample data. The coursework used the database name `edumind`. The session log is a transcript for review. Its later constraint and trigger statements are separate from the schema import.

The public assignment record removes the student number. The session log begins at the project database selection.
