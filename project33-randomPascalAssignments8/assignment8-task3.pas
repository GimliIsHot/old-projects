program Hello;
var times,starCount,i,counter:integer;

procedure outputLine(Count: integer);
begin
    for i:=1 to Count do
    begin
        write('*');
    end;
end;

begin
    writeln('Enter a number from 1 to 5 that sets how many times to run the procedure!');
    readln(times);
    writeln('Enter a number from 1 to 80 that sets how many stars per line!');
    readln(starCount);
    for counter:=1 to times do
    begin
        writeln();
        outputLine(starCount);
        writeln();
    end;
    writeln('End of program! Press any key.');
    readln();
    
end.
