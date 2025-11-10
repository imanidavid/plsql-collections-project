SET SERVEROUTPUT ON
DECLARE
  TYPE salary_varray IS VARRAY(3) OF NUMBER;
  TYPE emp_rec_t IS RECORD (
    emp_id NUMBER,
    emp_name VARCHAR2(100),
    salaries salary_varray
  );
  emp emp_rec_t;
BEGIN
  emp.emp_id := 501;
  emp.emp_name := 'Alice';
  emp.salaries := salary_varray(5000,5200,5400);
  DBMS_OUTPUT.PUT_LINE('Employee: ' || emp.emp_name);
  FOR i IN 1..emp.salaries.COUNT LOOP
    DBMS_OUTPUT.PUT_LINE('Salary ' || i || ': ' || emp.salaries(i));
  END LOOP;
END;
/