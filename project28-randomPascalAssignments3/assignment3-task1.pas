program FirstTask;
uses crt;
var a, b: integer;
begin
   writeln('Enter number a!');
   readln(a);
   writeln('Enter number b!');
   readln(b);
   clrscr; 
   readkey;
   writeln('Expression: ', 11*(b-a)-13*(a+b));
   writeln('Remainder: ',a mod b);
end.
