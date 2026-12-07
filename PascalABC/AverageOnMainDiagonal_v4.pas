program AverageOnMainDiagonal;

var
  a: array[1..100, 1..100] of real;
  n, i, j: integer;
  s: real;

begin
  writeln('Введіть розмір масиву:');
  repeat
    readln(n);
    if (n < 1) or (n > 100) then
      writeln('Введіть число від 1 до 100:');
  until (n >= 1) and (n <= 100);

  randomize;
  for i := 1 to n do
    for j := 1 to n do
      a[i,j] := random(201) - 100;

  writeln('Матриця:');
  for i := 1 to n do
  begin
    for j := 1 to n do
      write(a[i,j]:7:0);
    writeln;
  end;

  s := 0;
  writeln('Головна діагональ:');
  for i := 1 to n do
  begin
    write(a[i,i]:7:0);
    s := s + a[i,i];
  end;
  writeln;

  writeln('Середнє арифметичне: ', s/n:0:2);
end.