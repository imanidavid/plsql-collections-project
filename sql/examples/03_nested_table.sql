SET SERVEROUTPUT ON
DECLARE
  TYPE num_table IS TABLE OF NUMBER;
  nums num_table := num_table(5,10,15);
  total_sum NUMBER := 0;
BEGIN
  nums.DELETE(2);
  FOR i IN 1..nums.LAST LOOP
    IF nums.EXISTS(i) THEN
      DBMS_OUTPUT.PUT_LINE('Index ' || i || ': ' || nums(i));
      total_sum := total_sum + nums(i);
    END IF;
  END LOOP;
  DBMS_OUTPUT.PUT_LINE('Sum: ' || total_sum);
END;
/