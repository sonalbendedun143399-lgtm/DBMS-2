DECLARE
 no number(5):=5;
 sq number(20);
cube number(20);
 
BEGIN
 sq:=no*no;
 cube:=no*no*no;
 dbms_output.put_line(sq);
dbms_output.put_line(cube);
END;
/