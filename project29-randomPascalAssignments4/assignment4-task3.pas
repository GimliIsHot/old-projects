program Hello;
var i: integer;
var arr: array[1..4] of real;
begin
    for i:=1 to 4 do
    begin
        write('Enter value of element ' ,i, ': ');
        readln(arr[i]);
        writeln();
    end;
    writeln('Array elements output: ');
    for i:=1 to 4 do
    begin
        write(arr[i]:0:1, '   ');
    end;
end.
