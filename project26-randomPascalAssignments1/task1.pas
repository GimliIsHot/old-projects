program Hello;
var i,n: integer;
begin
  i:=1;
  writeln('Enter a number: ');
  readln(n);
  while i<=n do
    begin
        write('*');
        i:=i+1;
    end;
end.