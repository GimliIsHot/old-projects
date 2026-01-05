program Hello;
var countDivBy5,rowIndex,colIndex: integer;
var matrix: array[0..5, 0..6] of integer;
begin
    Randomize;
    countDivBy5:=0;
    writeln('Array elements output: ');
    for rowIndex:=0 to 5 do
    begin
    writeln();
        for colIndex:=0 to 6 do
            begin
                matrix[rowIndex,colIndex]:=random(123);
                write(matrix[rowIndex,colIndex], ' ');
                if matrix[rowIndex,colIndex] mod 5 = 0 then
                begin
                    countDivBy5:=countDivBy5+1;
                end;
            end;
    end;
    writeln();
  writeln('Divisible by 5 are ' ,countDivBy5, ' elements.');
end.
