## Overview

This assignment focuses on designing a relational database for **EventHive**, an event booking system, using PostgreSQL.

The database consists of three tables: `users`, `events`, and `bookings`. The goal is to establish proper relationships between these tables, enforce data integrity, and retrieve meaningful information using SQL queries.

## Part 1: ERD Design

The Entity Relationship Diagram (ERD) represents the database structure and relationships between the three entities.

**Entities:**

- `users`
- `events`
- `bookings`

**Relationships:**

1. One user can organize multiple events.
2. One user can make multiple bookings.
3. One event can have multiple bookings.

The `bookings` table acts as the junction table between users and events, representing the many-to-many relationship between attendees and events.

## Part 2: SQL Queries

Implemented the following SQL queries based on the assignment requirements:

1. **Booking History**
2. **Events Without Bookings**
3. **Available Tech Events**
4. **Ticket Sales and Revenue**

The SQL statements are available in [`queries.sql`](./queries.sql).

## Part 3: Viva Preparation

Prepared explanations for the following database concepts:

- Primary Keys and their importance.
- Foreign Keys and referential integrity.
- Difference between `WHERE` and `HAVING`.
- Difference between `INNER JOIN` and `LEFT JOIN`.

  **Video link:** `https://drive.google.com/file/d/1hSTcfGm2WQegMs7J2GcwTN6sONwb3AEC/view?usp=sharing`

---

## Assignment Information

- **Program:** Next Level AI Engineering Bootcamp
- **Batch:** 8
- **Assignment:** 03
- **Topic:** Database Design & SQL Queries
