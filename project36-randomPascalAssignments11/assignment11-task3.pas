program Hello;
var i, countGreater: integer;
var arr: array[1..15] of integer;
begin
    randomize;
    countGreater:=0;
    writeln('Array elements output: ');
    for i:=1 to 15 do
    begin
        arr[i]:=random(21)-10;
        write(arr[i], '     ');
        if arr[i]>5 then
        begin
            countGreater:=countGreater+1;
        end;
    end;
    writeln();
    writeln('Greater than 5: ' ,countGreater);
end.
