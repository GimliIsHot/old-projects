program Hello;
var code1, code2: integer;
var ch1,ch2: char;
begin
    write('Enter any character: ');
    readln(ch1);
    write('Enter any character: ');
    readln(ch2);
    code1:=ord(ch1);
    writeln('Character ',ch1, ' code: ',code1);
    code2:=ord(ch2);
    writeln('Character ',ch2, ' code: ',code2);
    if (code1>code2) then
        writeln(ch1,' code is greater than ',ch2)
    else if (code1<code2) then
        writeln(ch2,' code is greater than ', ch1)
    else
        writeln('Codes are equal.')
end.