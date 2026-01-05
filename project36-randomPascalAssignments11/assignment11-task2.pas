program Hello;
var i, sum: integer;
var arr: array[1..15] of integer;
begin
    randomize;
    sum:=0;
    writeln('Array elements output: ');
    for i:=1 to 15 do
    begin
        arr[i]:=random(31);
        write(arr[i], '     ');
        sum:=sum+arr[i];
    end;
    writeln('Average value: ' ,(sum/15):5:2);
end.
