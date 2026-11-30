-- Practical 2: Calculate student total, percentage and grade using Stud_ID
SET SERVEROUTPUT ON;

DECLARE
    V_ID NUMBER := &STUD_ID;
    V_NAME STUDENT_MARKS.Stud_Name%TYPE;
    V_TOTAL NUMBER;
    V_PER NUMBER(5,2);
    V_GRADE VARCHAR2(5);
BEGIN
    SELECT Stud_Name, M1 + M2 + M3 + M4 + M5
    INTO V_NAME, V_TOTAL
    FROM STUDENT_MARKS
    WHERE Stud_ID = V_ID;

    V_PER := V_TOTAL / 5;

    IF V_PER >= 90 THEN V_GRADE := 'A+';
    ELSIF V_PER >= 80 THEN V_GRADE := 'A';
    ELSIF V_PER >= 70 THEN V_GRADE := 'B';
    ELSIF V_PER >= 60 THEN V_GRADE := 'C';
    ELSIF V_PER >= 40 THEN V_GRADE := 'D';
    ELSE V_GRADE := 'F';
    END IF;

    UPDATE STUDENT_MARKS
    SET Total = V_TOTAL, Percentage = V_PER, Grade = V_GRADE
    WHERE Stud_ID = V_ID;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Student Name: ' || V_NAME);
    DBMS_OUTPUT.PUT_LINE('Total Marks: ' || V_TOTAL);
    DBMS_OUTPUT.PUT_LINE('Percentage: ' || V_PER || '%');
    DBMS_OUTPUT.PUT_LINE('Grade: ' || V_GRADE);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Student ID Not Found');
END;
/
