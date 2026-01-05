program Hello;
var code: integer;
var ch, answer: char;
begin
repeat
    write('Enter any character: ');
    readln(ch);
    code:=ord(ch);
    writeln('Character ' ,ch, ' code is: ',code);
    write('To continue enter y: ');
    readln(answer);
until answer<>'y';
end.