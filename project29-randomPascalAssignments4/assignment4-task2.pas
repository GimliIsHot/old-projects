program Hello;
var arr: array[1..5] of integer;
var i: integer;
begin
    randomize;
    for i:=1 to 5 do
    begin
        arr[i]:=random(11);
    end;
    writeln('Array elements output: ');
    for i:=1 to 5 do
    begin
        write(' ' ,arr[i]);
    end;
end.
