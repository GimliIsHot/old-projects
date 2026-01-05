program Hello;
var i,tmp1,tmp2: integer;
var arr1: array[0..13] of integer;
var arr2: array[0..13] of integer;
var resultArr: array[0..13] of integer;
begin
    randomize;
    writeln('First array: ');
    for i:=0 to 13 do
    begin
        arr1[i]:=random(26)-13;
        write(arr1[i], '    ');
    end;
    writeln();
    writeln('Second array: ');
    for i:=0 to 13 do
    begin
        arr2[i]:=random(26)-13;
        write(arr2[i], '    ');
    end;
    writeln();
    writeln('Result array: ');
    for i:=0 to 13 do
    begin
        resultArr[i]:=arr1[i]+arr2[i];
        write(resultArr[i], '    ');
    end;
end.
