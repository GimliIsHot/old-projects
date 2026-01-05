program Hello;
var matrix: array[1..3, 1..2] of integer;
var row,col: integer;
begin
    for row:=1 to 3 do
        begin
            for col:=1 to 2 do
                begin
                    writeln('Enter value of element [' ,row,',',col, ']: ');
                    readln(matrix[row, col]); // this readln works by the principle that the user enters the number for row 'row' and column 'col'.
                end;
        end;
    for row:=1 to 3 do
        begin
        writeln();
            for col:=1 to 2 do
                begin
                    write(matrix[row, col], '  ');
                end;
        end;
end.
