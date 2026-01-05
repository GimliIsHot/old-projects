program Hello;
var matrix: array[1..5, 1..4] of integer;
var row,col,rowSum,evenCount: integer;
begin
    randomize;
    evenCount:=0;
    rowSum:=0;
    writeln('Array elements output: ');
    for row:=1 to 5 do
    begin
        writeln();
        for col:=1 to 4 do
        begin
            matrix[row,col]:=random(30)-15;
            write('     ',matrix[row,col]);
            if matrix[row,col] mod 2 = 0 then
            begin
                evenCount:=evenCount+1;
            end;
        end;
    end;
    for col:=1 to 4 do
    begin
        rowSum:=rowSum+matrix[3, col];
    end;
    writeln();
    writeln();
    writeln('Even numbers: ',evenCount);
    writeln('Sum of numbers in row 3: ',rowSum);
end.
