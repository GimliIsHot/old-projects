program SecondTask;
uses crt;
var xValue, yValue: real;
begin
  writeln('Enter numbers x and y!');
  readln(xValue, yValue);
  if xValue>yValue then writeln('X-Y: ', xValue-yValue:5:2)
  else writeln('Y/X: ',yValue/xValue:5:2);
  writeln('Press Enter!');
  readkey;
end.
