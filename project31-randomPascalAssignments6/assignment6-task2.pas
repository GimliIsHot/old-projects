program Hello;
var numberValue, errorCode: integer;
var s1, s2, s3, s4: string;
begin
    write('Enter character string s1: ');
    readln(s1);
    val(s1, numberValue, errorCode);
    writeln('Number x is ' ,numberValue, ' and error code is: ' ,errorCode);
    s2:='';
    s3:=copy(s1, 1, (errorCode-1));
    insert(s3, s2 ,1); 
    s3:=copy(s1, (errorCode+1), length(s1));
    s4:=concat(s2,s3);
    errorCode:=numberValue;
    val(s4, numberValue, errorCode);
    writeln('Number x is ' ,numberValue, ' and error code is: ' ,errorCode);
end.
