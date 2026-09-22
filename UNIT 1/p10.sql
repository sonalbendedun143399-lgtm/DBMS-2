DECLARE
	n number;
	i number;
BEGIN
	n:=&n;
	FOR I IN 1..n LOOP
		DBMS_OUTPUT.PUT_LINE(i);
	END LOOP;
END;
/