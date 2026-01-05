program Hello;
var code: integer;
var ch: char;
begin
  write('Enter a number from 33 to 156: ');
  readln(code);
  ch:=chr(code);
  writeln('Code ' ,code, ' corresponds to character: ' ,ch);
  ch:=pred(chr(code));
  writeln('Previous character: ',ch);
  ch:=succ(chr(code));
  writeln('Next character: ',ch);
end.