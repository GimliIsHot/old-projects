program FirstTask;
uses crt;
var a, b: real;
begin
   clrscr;
   writeln('Enter two real numbers');
   readln(a, b);
   TextColor(Black);
   TextBackground(White);
   writeln('Expression: ' ,(a+b)/b:8:3);
   writeln('Square: ' ,sqr(a):8:3);
end.
