SET SERVEROUTPUT ON
DECLARE
  TYPE num_varray IS VARRAY(5) OF NUMBER;
  nums num_varray := num_varray(10,20,30);
  total NUMBER := 0;
BEGIN
  FOR i IN 1..nums.COUNT LOOP
    DBMS_OUTPUT.PUT_LINE('Element ' || i || ': ' || nums(i));
    total := total + nums(i);
  END LOOP;
  DBMS_OUTPUT.PUT_LINE('Sum: ' || total);
END;
/