SET SERVEROUTPUT ON
DECLARE
  cnt NUMBER := 0;
BEGIN
  <<outer_loop>>
  FOR i IN 1..5 LOOP
    cnt := cnt + 1;
    DBMS_OUTPUT.PUT_LINE('i=' || i || ' cnt=' || cnt);
    IF i = 3 THEN
      GOTO finish_label;
    END IF;
  END LOOP outer_loop;
  <<finish_label>>
  DBMS_OUTPUT.PUT_LINE('Exited via GOTO at cnt=' || cnt);
END;
/