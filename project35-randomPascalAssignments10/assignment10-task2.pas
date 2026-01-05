program Hello;
var i: integer;
var arr: array[1..20] of integer;
var shifted: array[1..20] of integer;
begin
    randomize;
    writeln('Created array: ');
    for i:=1 to 20 do
    begin
        arr[i]:=random(30);
        write('   ' ,arr[i]);
    end;
    writeln();
    writeln('Circular shift of elements to the right: ');
    shifted[1]:=arr[20];
    for i:=2 to 20 do
    begin
        shifted[i]:=arr[i-1];
        write('   ' ,shifted[i-1]);
    end;
    write('   ',shifted[20]);
end.
