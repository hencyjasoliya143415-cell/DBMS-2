-- Practical 1: Increase staff basic pay for a department by percentage (IN parameters)
SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE INCREASE_SALARY
(
    P_DNO IN NUMBER,
    P_PERCENT IN NUMBER
)
IS
BEGIN
    UPDATE STAFF
    SET BasicPay = BasicPay + (BasicPay * P_PERCENT / 100)
    WHERE Dno = P_DNO;

    IF SQL%ROWCOUNT > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Salary Updated Successfully');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Department Not Found');
    END IF;
    COMMIT;
END;
/

EXEC INCREASE_SALARY(10, 10);
