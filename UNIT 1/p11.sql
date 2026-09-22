DECLARE
	n number;
	i number;
BEGIN
	n:=&n;
	i:=1;
	WHILE I<=n LOOP
		DBMS_OUTPUT.PUT_LINE(i);
		i:=i+1;
	END LOOP;
END;
/