-- Practical 1: Use implicit cursor attribute SQL%ROWCOUNT
SET SERVEROUTPUT ON;

DECLARE
    V_COUNT NUMBER;
BEGIN
    UPDATE STAFF
    SET BasicPay = BasicPay * 1.10
    WHERE Dno = 10;

    V_COUNT := SQL%ROWCOUNT;

    IF V_COUNT > 0 THEN
        DBMS_OUTPUT.PUT_LINE(V_COUNT || ' Staff Records Updated Successfully');
    ELSE
        DBMS_OUTPUT.PUT_LINE('No Staff Found in Department 10');
    END IF;
    COMMIT;
END;
/
