program Soal3;
uses crt;

var
  Nama: string;
  Saldo, Bunga: longint;

function HitungBunga(saldo: longint): longint;
begin
  if saldo >= 1000000 then
    HitungBunga := round(saldo * 0.05)
  else
    HitungBunga := round(saldo * 0.02);
end;

procedure TampilSaldoAkhir(
  nama: string;
  saldo, bunga: longint
);
var
  SaldoAkhir: int64;
begin
  SaldoAkhir := saldo + bunga;

  writeln;
  writeln('===== INFORMASI TABUNGAN =====');
  writeln('Nama nasabah  : ', nama);
  writeln('Saldo awal    : Rp', saldo);
  writeln('Bunga         : Rp', bunga);
  writeln('Saldo akhir   : Rp', SaldoAkhir);
end;

begin
  clrscr;

  write('Masukkan nama nasabah: ');
  readln(Nama);

  write('Masukkan saldo: Rp');
  readln(Saldo);

  Bunga := HitungBunga(Saldo);
  TampilSaldoAkhir(Nama, Saldo, Bunga);

  readln;
end.