program Hello;
var numberValue,factorialValue,i,loopFlag:integer;
var answer:string;

procedure factorialCalc(n:integer);
begin
    for i:=1 to n do
    begin
        factorialValue:=factorialValue*i;
    end;
end;

begin
    loopFlag:=1;
    while loopFlag=1 do
    begin
        writeln('Do you want to calculate factorials? (j-yes, other keys-no)?');
        readln(answer);
        if answer = 'j' then
            begin
                factorialValue:=1;
                writeln('Factorial calculation.');
                writeln('Enter a number from 1 to 10: ');
                readln(numberValue);
                factorialCalc(numberValue);
                writeln('Factorial is: ',factorialValue);
            end
        else
            begin
                loopFlag:=2;
                writeln('Press Enter to finish!');
                readln();
            end;
    end;
end.
