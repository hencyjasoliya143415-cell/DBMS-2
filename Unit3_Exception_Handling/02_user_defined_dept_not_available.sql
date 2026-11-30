-- Practical 2: Cursor insert into STAFF_BACKUP; user-defined exception
SET SERVEROUTPUT ON;

DECLARE
    V_DNO NUMBER := &DNO;
    CURSOR C_STAFF IS SELECT * FROM STAFF WHERE Dno = V_DNO;
    V_COUNT NUMBER := 0;
    DEPT_NOT_AVAILABLE EXCEPTION;
BEGIN
    FOR REC IN C_STAFF LOOP
        INSERT INTO STAFF_BACKUP
        VALUES (REC.SID, REC.SName, REC.Dno, REC.Dname,
                REC.Gender, REC.Age, REC.BasicPay);
        V_COUNT := V_COUNT + 1;
    END LOOP;

    IF V_COUNT = 0 THEN
        RAISE DEPT_NOT_AVAILABLE;
    END IF;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE(V_COUNT || ' Records Inserted into STAFF_BACKUP');
EXCEPTION
    WHEN DEPT_NOT_AVAILABLE THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: Department Not Available');
END;
/
