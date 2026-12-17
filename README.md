
# 📚 Bibliotech — Library Management Database

<p align="center">
  <img src="https://img.shields.io/badge/MySQL-8.4-4479A1?style=for-the-badge&logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/Docker-Containerized-2496ED?style=for-the-badge&logo=docker&logoColor=white" />
  <img src="https://img.shields.io/badge/SQL-Database-F29111?style=for-the-badge&logo=amazondocumentdb&logoColor=white" />
  <img src="https://img.shields.io/badge/Status-In_Development-orange?style=for-the-badge" />
</p>

<p align="center">
  A lightweight relational database project for managing a library, built with MySQL 8.4 and Docker.
</p>

---

## 📖 About The Project

**Bibliotech** is a library management database designed to demonstrate relational database concepts and SQL operations through a practical example.

The project focuses on database design, table relationships, data manipulation, and containerization using Docker.

It provides a structured MySQL database with sample data and CRUD operations to demonstrate how a library system manages its information.

> **Project Scope:** This project focuses exclusively on the database layer and Docker configuration. It does not include a frontend interface or backend API.

## 🛠️ Technologies Used

<p align="center">
  <img src="https://skillicons.dev/icons?i=mysql,docker,git,github" />
</p>

| Technology | Purpose |
|:---|:---|
| MySQL 8.4 | Relational database management |
| SQL | Database queries and operations |
| Docker | Database containerization |
| Git | Version control |

## ✨ Features

- 🗄️ Relational database design with five interconnected tables.
- 🔗 One-to-Many and Many-to-Many relationships.
- 🔑 Primary Keys and Foreign Keys.
- ⚡ Automatic ID generation using AUTO_INCREMENT.
- 🔄 Complete CRUD operations (Create, Read, Update, Delete).
- 🔍 SQL JOIN operations for retrieving related data.
- 📊 Aggregate functions such as COUNT, AVG, SUM, MIN, and MAX.
- 🐳 Dockerized MySQL 8.4 environment.
- 📈 Entity-Relationship (ER) diagram.

## 📁 Project Structure

```text
bibliotech/
│
├── Dockerfile       # MySQL 8.4 container configuration
├── diagram.png      # Entity-Relationship diagram
├── schema.sql       # Database schema and relationships
└── test.sql         # Sample data and CRUD operations
```

## 🗄️ Database Architecture

The database consists of five relational tables:

| Table | Description |
|:---|:---|
| `members` | Stores library members and their personal information. |
| `books` | Stores book details, authors, ISBNs, and available copies. |
| `categories` | Stores book categories and descriptions. |
| `ready` | Manages book loans between members and books. |
| `catgbook` | Junction table connecting books and categories. |

### 🔗 Database Relationships

- **Members → Ready:** One-to-Many. A member can have multiple loan records.
- **Books → Ready:** One-to-Many. A book can appear in multiple loan records over time.
- **Books ↔ Categories:** Many-to-Many. A book can belong to multiple categories, and a category can contain multiple books.

### 📊 Entity-Relationship Diagram

<p align="center">
  <img src="diagram.png" alt="Bibliotech Entity Relationship Diagram" width="850"/>
</p>

<p align="center">
  <i>Visual representation of the database tables and their relationships.</i>
</p>

## 🐳 Getting Started with Docker

The project uses Docker to run a MySQL 8.4 database in an isolated container.

### Prerequisites

Make sure you have installed:

- [Docker](https://www.docker.com/)
- [Git](https://git-scm.com/)

### 1. Clone the Repository

```bash
git clone <your-repository-url>
cd bibliotech
```

### 2. Build the Docker Image

```bash
docker build -t bibliotech .
```

### 3. Run the Container

```bash
docker run -d \
  -p 3306:3306 \
  --name bibliotech \
  bibliotech
```

### 4. Check the Container

```bash
docker ps
```

To view the container logs:

```bash
docker logs bibliotech
```

## ⚙️ Default Configuration

| Setting | Value |
|:---|:---|
| Database | `app_db` |
| Username | `app_user` |
| Password | `app_password` |
| Root Password | `secret` |
| Port | `3306` |
| MySQL Version | `8.4` |
| Data Directory | `/var/lib/mysql` |

> ⚠️ These are development credentials. Do not use them in production environments.

## 🧪 SQL Operations

The `test.sql` file contains example queries demonstrating the four main SQL operations:

| Operation | Description |
|:---|:---|
| CREATE | Insert sample members, books, categories, and loans. |
| READ | Retrieve records using SELECT, WHERE, and JOIN. |
| UPDATE | Modify existing records and book availability. |
| DELETE | Remove records and associated relationships. |

### Example: Retrieving Books and Their Categories

```sql
SELECT
    books.id,
    books.title,
    categories.label AS category
FROM books
LEFT JOIN catgbook
    ON books.id = catgbook.book_id
LEFT JOIN categories
    ON catgbook.categorie_id = categories.id;
```

This query demonstrates how JOIN operations retrieve related information from multiple tables.

## ⚠️ Known Issues & Improvements

- **Missing column:** `test.sql` references a `test` column in the `members` table. Ensure that this column exists in `schema.sql` or remove it from the INSERT statement.
- **Naming consistency:** Some identifiers contain spelling inconsistencies, such as `realase_date`, `catgbook`, and `status_`.
- **Diagram consistency:** The ER diagram uses French entity names, while the SQL schema uses English table names. Aligning both would improve readability.
- **Database persistence:** Consider configuring a Docker volume to preserve database data when containers are recreated.

## 🎯 Learning Objectives

This project provides practical experience with:

- Relational database design.
- Database normalization and relationships.
- Primary and Foreign Keys.
- SQL constraints and cascading operations.
- CRUD operations.
- JOIN, GROUP BY, HAVING, and ORDER BY.
- Built-in SQL functions.
- MySQL containerization with Docker.


