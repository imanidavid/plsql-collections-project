SET SERVEROUTPUT ON
DECLARE
  TYPE emp_rec_t IS RECORD (
    emp_id NUMBER,
    emp_name VARCHAR2(100),
    salary NUMBER
  );
  emp_rec emp_rec_t;
BEGIN
  emp_rec.emp_id := 201;
  emp_rec.emp_name := 'John Doe';
  emp_rec.salary := 4500;
  DBMS_OUTPUT.PUT_LINE('ID: ' || emp_rec.emp_id || ', Name: ' || emp_rec.emp_name || ', Salary: ' || emp_rec.salary);
  DECLARE
    e_row employees%ROWTYPE;
  BEGIN
    SELECT * INTO e_row FROM employees WHERE employee_id = 100;
    DBMS_OUTPUT.PUT_LINE('Table-based record: ' || e_row.first_name || ' ' || e_row.last_name);
  EXCEPTION
    WHEN NO_DATA_FOUND THEN
      DBMS_OUTPUT.PUT_LINE('No employee 100');
  END;
END;
/