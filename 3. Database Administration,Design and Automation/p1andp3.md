# Assessment 3: Database Administration, Design & Automation

## Part 1: Database Architecture

### 1. Views

A VIEW is a virtual table based on the result of a query.

Benefits:

* Simplifies complex queries.
* Improves readability.
* Provides reusable query logic.
* Can improve security by hiding sensitive columns.

Example:

```sql id="odl2li"
CREATE VIEW ActiveStudents AS
SELECT *
FROM students
WHERE is_active = TRUE;
```

---

### 2. Indexes

Yes, an index should be added on the email column.

Example:

```sql id="4mws6l"
CREATE INDEX idx_email
ON students(email);
```

Reason:

* Speeds up searches on large tables.
* Reduces full table scans.

Trade-off:

* Slightly slower INSERT, UPDATE, and DELETE operations because the index must also be updated.

---

### 3. Atomicity

Atomicity means a transaction is treated as a single unit of work.

Example:

Bank Transfer:

1. Deduct ₹1000 from Account A.
2. Add ₹1000 to Account B.

If either operation fails:

* Entire transaction is rolled back.
* No partial updates occur.

This ensures data consistency.

---

## Part 3: Advanced Logic

### 8. Cursors

Answer:

**B) They process row-by-row, which is significantly slower than set-based operations.**

Reason:

* SQL is optimized for set-based processing.
* Cursors consume more memory and processing time.
* They should be used only when row-by-row logic is unavoidable.

---

### 9. Audit Trail Trigger

#### a) Which trigger type is most appropriate?

**AFTER UPDATE**

Reason:

* Ensures the update has completed successfully before logging.

#### b) Which keywords reference old and new values?

**OLD** and **NEW**

Example:

```sql id="tq4i3r"
OLD.salary
NEW.salary
```
