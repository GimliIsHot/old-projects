program Hello;
var strLength, position: integer;
var s1, s2: string;
begin
  writeln ('Processing string 123899!');
  s1:='123899';
  s2:=s1;
  writeln('String s2: ' ,s2);
  delete(s2, 5 ,1);
  insert('4567', s2, 4);
  writeln('String s2: ' ,s2);
  strLength:=length(s2);
  position:=pos('5', s2);
  writeln('String ' ,s2, ' length is ' ,strLength, ' ,position of 5 is ' ,position);
end.
