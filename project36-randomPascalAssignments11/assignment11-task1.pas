program Hello;
var i, sum: integer;
var arr: array[1..10] of integer;
begin
    sum:=0;
    for i:=1 to 10 do
    begin
        writeln('Enter element ' ,i, ': ');
        readln(arr[i]);
    end;
    writeln('Array elements output: ');
    for i:=1 to 10 do
    begin
        write(arr[i], '     ');
        sum:=sum+arr[i];
    end;
    writeln();
    writeln('Array elements sum: ',sum);
end.
