program Hello;
var i,temp,j: integer;
var arr: array[1..20] of integer;
begin
    randomize;
    writeln('Created array: ');
    for i:=1 to 20 do
    begin
        arr[i]:=random(31);
        write('   ' ,arr[i]);
    end;
    temp:=0;
    writeln();
    writeln('Sorted array: ');
    for i := 1 to 19 do
    begin
    for j := i + 1 to 20 do
    begin
      if arr[j] > arr[i] then
      begin
        temp := arr[i];
        arr[i] := arr[j];
        arr[j] := temp;
      end;
    end;
  end;
  
  for i := 1 to 20 do
  begin
    write(' ', arr[i]);
  end;
end.
