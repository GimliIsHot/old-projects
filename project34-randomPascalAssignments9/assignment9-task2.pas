program Hello;
var m: array[1..5, 1..3] of integer;
var row,col,rowSum: integer;
begin
    randomize;
    rowSum:=0;
    writeln('Array elements output: ');
    for row:=1 to 5 do
        begin
        writeln();
            for col:=1 to 3 do
                begin
                    m[row, col]:=random(30);
                    write(m[row, col], '  ');
                    if row=3 then
                        begin
                            rowSum:=rowSum+m[row,col];
                        end;
                end;
        end;
    writeln();
    writeln('Sum of row 3 is: ' ,rowSum);
end.
