SET SERVEROUTPUT ON
DECLARE
  TYPE pop_t IS TABLE OF NUMBER INDEX BY VARCHAR2(64);
  city_population pop_t;
  v_key VARCHAR2(64);
BEGIN
  city_population('Kigali') := 1200000;
  city_population('Musanze') := 450000;
  DBMS_OUTPUT.PUT_LINE('Population of Kigali: ' || city_population('Kigali'));
  v_key := city_population.FIRST;
  WHILE v_key IS NOT NULL LOOP
    DBMS_OUTPUT.PUT_LINE('City ' || v_key || ' => ' || city_population(v_key));
    v_key := city_population.NEXT(v_key);
  END LOOP;
END;
/