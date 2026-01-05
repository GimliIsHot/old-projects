program Hello;
var i,posCount1,posCount2: integer;
var arr1: array[0..13] of integer;
var arr2: array[0..13] of integer;
var resultArr: array[0..13] of integer;
begin
    randomize;
    posCount1:=0;
    posCount2:=0;
    writeln('First array: ');
    for i:=0 to 13 do
    begin
        arr1[i]:=random(26)-13;
        write(arr1[i], '    ');
        if arr1[i] > 0 then
        begin
            posCount1:=posCount1+1;
        end;
    end;
    writeln();
    writeln('Positive numbers in array: ' ,posCount1);
    writeln();
    writeln('Second array: ');
    for i:=0 to 13 do
    begin
        arr2[i]:=random(26)-13;
        write(arr2[i], '    ');
        if arr2[i] > 0 then
        begin
            posCount2:=posCount2+1;
        end;
    end;
    writeln();
    writeln('Positive numbers in array: ' ,posCount2);
    writeln();
    if posCount2 > posCount1 then
    begin
        writeln('Second array has more positive numbers. ')
    end
    else if posCount1 > posCount2 then
    begin
        writeln('First array has more positive numbers. ')
    end
    else 
    begin
        writeln('Counts are equal.')
    end;
end.	
