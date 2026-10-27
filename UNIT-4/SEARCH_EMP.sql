CREATE OR REPLACE PROCEDURE SEARCH_EMP
(
    p_eid IN NUMBER,
    p_ename OUT VARCHAR2
)
IS
BEGIN
    SELECT ENAME
    INTO p_ename
    FROM EMP
    WHERE EID = p_eid;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_ename := NULL;
        DBMS_OUTPUT.PUT_LINE('Employee not found');
END;
/