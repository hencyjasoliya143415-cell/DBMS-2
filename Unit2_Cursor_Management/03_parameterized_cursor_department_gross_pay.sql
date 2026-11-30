-- Practical 3: Parameterized cursor for department-wise basic pay and gross pay total
SET SERVEROUTPUT ON;

DECLARE
    CURSOR C_DEPT IS
        SELECT DISTINCT Dno, Dname FROM STAFF ORDER BY Dno;

    CURSOR C_STAFF(P_DNO NUMBER) IS
        SELECT SID, SName, BasicPay
        FROM STAFF
        WHERE Dno = P_DNO
        ORDER BY SID;

    V_GROSS NUMBER;
    V_TOTAL NUMBER;
BEGIN
    FOR D IN C_DEPT LOOP
        DBMS_OUTPUT.PUT_LINE('Department: ' || D.Dname);
        V_TOTAL := 0;

        FOR S IN C_STAFF(D.Dno) LOOP
            DBMS_OUTPUT.PUT_LINE('Staff Name: ' || S.SName ||
                                 '  Basic Pay: ' || S.BasicPay);
            V_GROSS := S.BasicPay + (S.BasicPay * 0.15)
                       + (S.BasicPay * 0.50) + 500
                       - (S.BasicPay * 0.10);
            V_TOTAL := V_TOTAL + V_GROSS;
        END LOOP;

        DBMS_OUTPUT.PUT_LINE('Total Gross Pay: ' || V_TOTAL);
        DBMS_OUTPUT.PUT_LINE('--------------------');
    END LOOP;
END;
/
