program Hello;
var i, maxValue, maxIndex: integer;
var arr: array[1..10] of integer;
begin
    randomize;
    maxValue:=0;
    maxIndex:=1;
    writeln('Array elements output: ');
    for i:=1 to 10 do
    begin
        arr[i]:=random(21);
        write(arr[i], '     ');
        if arr[i]>maxValue then
            begin
                maxValue:=arr[i];
            end;
    end;
    
    for i:=1 to 10 do
    begin
        if arr[i]>=maxValue then
            begin
                maxValue:=arr[i];
                maxIndex:=i;
                writeln();
                writeln('Largest number is ' ,maxValue, ' with index: ' ,maxIndex);
            end;
    end;
end.
