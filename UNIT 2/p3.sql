CREATE TABLE employees (
    employee_id NUMBER PRIMARY KEY,
    first_name VARCHAR2(30),
    department_id NUMBER,
    salary NUMBER(10,2)
);


INSERT INTO employees VALUES (1, 'Rahul', 10, 25000);
INSERT INTO employees VALUES (2, 'Amit', 20, 45000);
INSERT INTO employees VALUES (3, 'Priya', 10, 55000);
INSERT INTO employees VALUES (4, 'Neha', 30, 35000);
INSERT INTO employees VALUES (5, 'Riya', 20, 60000);
INSERT INTO employees VALUES (6, 'Karan', 30, 40000);
INSERT INTO employees VALUES (7, 'Ankit', 10, 50000);

COMMIT;

SET SERVEROUTPUT ON;

DECLARE
    CURSOR emp_cursor IS
        SELECT first_name, department_id, salary
        FROM employees
        ORDER BY salary DESC;

    v_name employees.first_name%TYPE;
    v_dept employees.department_id%TYPE;
    v_salary employees.salary%TYPE;

BEGIN
    OPEN emp_cursor;

    LOOP
        FETCH emp_cursor INTO v_name, v_dept, v_salary;

        EXIT WHEN emp_cursor%NOTFOUND OR emp_cursor%ROWCOUNT > 5;

        DBMS_OUTPUT.PUT_LINE(
            v_name || '  ' || v_dept || '  ' || v_salary
        );
    END LOOP;

    CLOSE emp_cursor;
END;
/