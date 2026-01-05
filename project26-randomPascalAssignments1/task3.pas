program Hello;
var limit, sum, step, current: integer;
begin
    writeln('Enter an integer: ');
    readln(limit);
    sum:=0;
    current:=4;
    step:=0;
    while current<=limit do
        begin
            current:=current+4;
            step:=step+4;
            sum:=sum+step;
        end;
    writeln('Sum: ',sum);
end.