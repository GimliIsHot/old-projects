program Hello;
var arr1: array[1..13] of integer;
var arr2: array[1..13] of integer;
var resultArr: array[1..13] of real;
var i,countLess,maxValue: integer;
begin
    countLess:=0;
    maxValue:=0;
    randomize;
    writeln('First array: ');
    for i:=1 to 13 do
    begin
        arr1[i]:=random(46)+1;
        write('   ' ,arr1[i]);
        if arr1[i] < 27 then
        begin
            countLess:=countLess+1;
        end;
    end;
    writeln();
    writeln('Second array: ');
    for i:=1 to 13 do
    begin
        arr2[i]:=random(46)+1;
        write('   ' ,arr2[i]);
        if maxValue <= arr2[i] then
        begin
            maxValue:=arr2[i];
        end;
    end;
    writeln();
    writeln('Result array: ');
    for i:=1 to 13 do
    begin
        resultArr[i]:=arr1[i]/arr2[i];
        write(resultArr[i]:6:2);
    end;
    writeln();
    writeln();
    writeln('Less than number 27 in the first array: ' ,countLess, ' elements.');
    writeln('Largest in 2nd array: ',maxValue);
end.
