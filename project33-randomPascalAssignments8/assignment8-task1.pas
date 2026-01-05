program Hello;
var resultValue,num1,num2: integer;

function addNumbers(n1, n2:integer): integer;
    begin
        addNumbers:=n1+n2;
    end;
    
begin
    writeln('Enter two integers: ');
    readln(num1,num2);
    resultValue:=addNumbers(num1,num2);
    writeln('Sum is: ',resultValue);
end.
