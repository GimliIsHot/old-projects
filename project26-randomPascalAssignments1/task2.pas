program Hello;
var startValue, endValue, sum: integer;
begin
    writeln('Enter two integers - start and end');	
    readln(startValue, endValue);
    sum:=0;
    while startValue<=endValue do 
        begin
            write(' ', startValue);
            sum:=sum+startValue;
            startValue:=startValue+1;
        end;
    writeln('');
    writeln('Sum is: ' ,sum);
end.