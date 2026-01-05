program Hello;
var m: array[1..2, 1..3] of integer;
var row,col,sum: integer;
begin
    randomize;
    sum:=0;
    writeln('Array elements output: ');
    for row:=1 to 2 do
        begin
        writeln();
            for col:=1 to 3 do
                begin
                    m[row, col]:=random(30)-15;
                    write(m[row, col], '  ');
                    sum:=sum+m[row, col];
                end;
        end;
    writeln();
    writeln('Sum is: ' ,sum);
end.
