program Hello;
var coefA,coefB,coefC,discriminant,root1,root2,loopFlag:real;
var answer:string;

procedure calculate(coef1,coef2,coef3: real);
begin
    discriminant:=(coef2*coef2)-4*coef1*coef3;
    if discriminant > 0 then
        begin
            root1:=(-coef2+sqrt((coef2*coef2)-(4*coef1*coef3)))/(2*coef1);
            root2:=(-coef2-sqrt((coef2*coef2)-(4*coef1*coef3)))/(2*coef1);
            writeln('There are two roots: ');
            write('x1 = ',root1:5:2, ' ');
            write('x2 = ',root2:5:2);
            writeln();
        end
    else if discriminant = 0 then
        begin
            root1:=-coef2/(2*coefA);
            write('There is one root: x= ');
            writeln(root1:5:2);
        end
    else if discriminant < 0 then
        begin
            writeln('No real roots.');
        end;
end;

begin
    loopFlag:=1;
    while loopFlag=1 do
    begin
    writeln('Do you want to solve a quadratic equation? (j-yes, other keys-no)?');
    readln(answer);
    if answer = 'j' then
        begin
            write('Enter quadratic equation coefficients: ');
            readln(coefA,coefB,coefC);
            calculate(coefA,coefB,coefC);
        end
    else
        begin
            loopFlag:=2;
            writeln('End of program! Press Enter!');
            readln();
        end;
    end;
end.
