-- 4. Stored Procedure

DELIMITER $$

CREATE PROCEDURE GetStudentsByStatus(
IN p_status BOOLEAN
)
BEGIN
SELECT *
FROM students
WHERE is_active = p_status;
END $$

DELIMITER ;

---

-- Example Usage

CALL GetStudentsByStatus(TRUE);

---

-- 5. Stored Function

DELIMITER $$

CREATE FUNCTION CalculateTax(
p_price DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)

DETERMINISTIC

BEGIN
RETURN p_price * 1.10;
END $$

DELIMITER ;

---

-- Example Usage

SELECT CalculateTax(1000);

---

-- 6. Trigger

DELIMITER $$

CREATE TRIGGER before_insert_student
BEFORE INSERT
ON students

FOR EACH ROW

BEGIN

```
IF NEW.email = 'invalid@test.com' THEN

    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Invalid email address';

END IF;
```

END $$

DELIMITER ;

---

-- 7. Transaction Block

START TRANSACTION;

UPDATE students
SET is_active = FALSE
WHERE student_id = 1;

DELETE FROM enrollments
WHERE student_id = 1;

IF ROW_COUNT() = 0 THEN
ROLLBACK;
ELSE
COMMIT;
END IF;

```
```
