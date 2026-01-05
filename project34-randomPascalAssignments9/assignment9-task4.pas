program Hello;
var m: array[1..5, 1..3] of integer;
var row,col,maxValue,maxRow,maxCol: integer;
begin
    randomize;
    maxValue:=-1;
    writeln('Array elements output: ');
    for row:=1 to 5 do
        begin
        writeln();
            for col:=1 to 3 do
                begin
                    m[row, col]:=random(3);
                    write(m[row, col], '  ');
                    if m[row, col] > maxValue then
                        begin
                            maxValue:=m[row, col];
                            maxRow:=row;
                            maxCol:=col;
                        end;
                end;
        end;
    writeln();
    writeln('Largest number ' ,maxValue, ' is located in row ' ,maxRow, ' and column ',maxCol,'.');
    for row:=maxRow+1 to 5 do
    begin
        for col:=maxCol+1 to 3 do
            begin
                if m[row,col] = maxValue then
                begin
                    writeln('Largest number ' ,maxValue, ' is located in row ' ,row, ' and column ',col,'.');
                end;
            end;
    end;
end.
