program Soal2;

const
  Maks = 50;

var
  Setoran: array[1..Maks] of longint;
  N, i: integer;
  Total, Terkecil: int64;
  RataRata: real;

begin

  repeat
    write('Masukkan jumlah setoran (1-50): ');
    readln(N);

    if (N < 1) or (N > Maks) then
      writeln('Jumlah data harus 1-50!');
  until (N >= 1) and (N <= Maks);

  Total := 0;

  for i := 1 to N do
  begin
    write('Masukkan setoran ke-', i, ': Rp');
    readln(Setoran[i]);

    Total := Total + Setoran[i];

    if i = 1 then
      Terkecil := Setoran[i]
    else if Setoran[i] < Terkecil then
      Terkecil := Setoran[i];
  end;

  RataRata := Total / N;

  writeln;
  writeln('===== HASIL PENGOLAHAN DATA =====');
  writeln('Total seluruh setoran : Rp', Total);
  writeln('Rata-rata setoran     : Rp', RataRata:0:2);
  writeln('Setoran terkecil      : Rp', Terkecil);

  readln;
end.