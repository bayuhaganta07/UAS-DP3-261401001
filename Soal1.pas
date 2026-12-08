program Soal1;
uses crt;

var
  N, i, total: integer;

begin
  clrscr;

  repeat
    write('Masukkan N (1-100): ');
    readln(N);

    if (N < 1) or (N > 100) then
      writeln('Input tidak valid! Masukkan angka 1-100.');
  until (N >= 1) and (N <= 100);

  i := 1;
  total := 0;

  writeln;
  write('Deret: ');

  while i <= N do
  begin

    if i mod 2 <> 0 then
    begin
      i := i + 1;
      continue;
    end;

    if i mod 4 = 0 then
    begin
      i := i + 1;
      continue;
    end;

    write(i, ' ');
    total := total + i;

    i := i + 1;
  end;

  writeln;
  writeln('Total: ', total);

  readln;
end.