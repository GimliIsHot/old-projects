program Hello;
var resultValue,baseValue,exponentValue: real;
var loopFlag:integer;
var answer: string;

function exponentiation(x, y:real): real;
    begin
        exponentiation:=x+y;
        exponentiation:=exp(x*ln(y)); 
    end;
    
begin
    loopFlag:=1;
    while loopFlag=1 do
        begin
            writeln('Do you want to calculate powers? (j-yes, other keys-no)?');
            readln(answer);
            if answer = 'j' then
            begin
                writeln('Integer power.');
                write('Enter a number: ');
                readln(baseValue);
                write('Enter an exponent: ');
                readln(exponentValue);
                resultValue:=exponentiation(exponentValue,baseValue);
                writeln('Power: ',resultValue:0:0);
            end
            else
            begin
                loopFlag:=2;
                writeln('Press Enter to finish!');
                readln();
            end;
        end;
end.
