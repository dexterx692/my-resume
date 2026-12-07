program AverageOnMainDiagonal;

var
  a: array[1..100, 1..100] of real;
  n, i, j: integer;
  s: real;

begin
  writeln('Введіть розмір масиву:');
  readln(n);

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
  for i := 1 to n do
    s := s + a[i,i];

  writeln('Середнє арифметичне: ', s/n:0:2);
end.