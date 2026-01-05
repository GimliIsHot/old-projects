program Hello;
var startCode, endCode, i: integer;
var ch: char;
begin
    write('Enter two numbers in the range from 33 to 127 (s1<s2): ');
    readln(startCode, endCode);
    for i:=startCode to endCode do
    begin
        ch:=chr(i);
        writeln('ASCII code ',i, ' corresponds to character: ',ch);
    end;
end.