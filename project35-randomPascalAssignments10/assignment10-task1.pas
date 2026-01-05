program Hello;
var row, col: integer;
var intArr: array[1..4, 1..5] of integer;
var resultArr: array[1..4, 1..5] of real;
begin
    writeln('Array elements output: ');
    randomize;
    for row:=1 to 4 do
        begin
            writeln();
            for col:=1 to 5 do
                begin
                    intArr[row, col]:=random(60)-30;
                    write(intArr[row, col], '  ');
                end;
        end;
    writeln();
    writeln('Result array output: ');
    for row:=1 to 4 do
        begin
            writeln();
            for col:=1 to 5 do
                begin
                    if intArr[row,col] > 0 then 
                        begin
                            resultArr[row,col]:=sqrt(intArr[row,col]);
                        end
                    else if intArr[row,col] < 0 then
                        begin
                            resultArr[row,col]:=sqr(intArr[row,col]);
                        end
                    else if intArr[row,col] = 0 then
                        begin
                            resultArr[row,col]:=intArr[row,col];
                        end;
                    write(resultArr[row, col]:10:2, '  ');
                end;
        end;
end.
