-- Practical 2: Display top 3 highest paid staff using cursor FOR loop
SET SERVEROUTPUT ON;

DECLARE
    CURSOR C_STAFF IS
        SELECT SName, BasicPay
        FROM STAFF
        ORDER BY BasicPay DESC;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Top 3 Highest Paid Staff Members');
    FOR REC IN C_STAFF LOOP
        EXIT WHEN C_STAFF%ROWCOUNT > 3;
        DBMS_OUTPUT.PUT_LINE('Name: ' || REC.SName ||
                             '  Basic Pay: ' || REC.BasicPay);
    END LOOP;
END;
/
