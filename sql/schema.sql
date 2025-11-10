CREATE TABLE employees (
  employee_id   NUMBER PRIMARY KEY,
  first_name    VARCHAR2(50),
  last_name     VARCHAR2(50),
  department_id NUMBER,
  salary        NUMBER
);

INSERT INTO employees VALUES (100, 'Alice', 'Smith', 10, 5000);
INSERT INTO employees VALUES (101, 'Bob', 'Jones', 10, 6000);
INSERT INTO employees VALUES (102, 'Carol', 'Lee', 20, 7000);
COMMIT;