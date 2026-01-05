program Hello;
var num1, num2, code, resultValue: integer;
var expr, part1, part2, oper: string;
begin
    write('Enter an expression in the form x+y or x-y: ');
    readln(expr);
    part1:=copy(expr, 1 ,1);
    writeln('',part1);
    part2:=copy(expr, 3, 3);
    writeln('',part2);
    oper:=copy(expr, 2, 1);
    writeln('' ,oper);
    if oper='-' then
        begin
            val(part2,num2,code);
            val(part1,num1,code);
            resultValue:=num1-num2;
            writeln('Difference is: ',resultValue);
        end
    else if oper='+' then
        writeln('OK')
    else
        writeln('Invalid operator.');
end.
