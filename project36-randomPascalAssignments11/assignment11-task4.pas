program Hello;
var i, maxValue: integer;
var arr: array[1..10] of integer;
begin
    randomize;
    maxValue:=0;
    writeln('Array elements output: ');
    for i:=1 to 10 do
    begin
        arr[i]:=random(21);
        write(arr[i], '     ');
        if arr[i]>maxValue then
        begin
            maxValue:=arr[i];
        end;
    end;
    writeln();
    writeln('Largest: ' ,maxValue);
end.
