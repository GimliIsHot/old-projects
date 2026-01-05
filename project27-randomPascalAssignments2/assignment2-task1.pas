program Hello;
var code: integer;
var ch: char;
begin
  write('Enter any character: ');
  readln(ch);
  code:=ord(ch);
  write('Character code is: ',code);
end.