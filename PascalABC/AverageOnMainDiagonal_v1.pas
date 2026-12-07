program AverageOnMainDiagonal;

var
  a: array[1..100, 1..100] of real;
  n, i, j: integer;
  s: real;

begin
  writeln('Введіть розмір масиву:');
  readln(n);

  writeln('Введіть елементи масиву:');
  for i := 1 to n do
    for j := 1 to n do
      read(a[i,j]);

  s := 0;
  for i := 1 to n do
    s := s + a[i,i];

  writeln('Середнє арифметичне: ', s/n:0:2);
end.