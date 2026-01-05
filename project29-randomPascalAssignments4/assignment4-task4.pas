program Hello;
var i: integer;
var arr: array[1..7] of integer;
begin
    randomize;
    for i:=1 to 7 do
    begin
        arr[i]:=random(11)-5;
    end;
    writeln('Array elements output: ');
    for i:=1 to 7 do
    begin
        write('     ',arr[i]);
    end;
end.
