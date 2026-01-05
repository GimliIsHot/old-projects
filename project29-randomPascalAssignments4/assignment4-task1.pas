program Hello;
var i: integer;
var arr: array[1..5] of integer;
begin
    for i:=1 to 5 do
    begin
        write('Enter value of element ' ,i, ': ');
        readln(arr[i]);
        writeln();
    end;
    writeln('Array elements output: ');
    for i:=1 to 5 do
    begin
        write(arr[i], '   ');
    end;
end.