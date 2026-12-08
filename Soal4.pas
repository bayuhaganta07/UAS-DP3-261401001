program Soal4;
uses crt;

const
  Maks = 30;

type
  TNasabah = record
    NoRek: string;
    Nama: string;
    SaldoAwal: longint;
    Setoran: longint;
    SaldoAkhir: longint;
  end;

var
  Nasabah: array[1..Maks] of TNasabah;
  N, i: integer;

begin
  clrscr;

  repeat
    write('Masukkan jumlah nasabah (1-30): ');
    readln(N);

    if (N < 1) or (N > Maks) then
      writeln('Jumlah nasabah harus 1-30!');
  until (N >= 1) and (N <= Maks);

  for i := 1 to N do
  begin
    writeln;
    writeln('Data Nasabah ke-', i);

    write('Nomor rekening : ');
    readln(Nasabah[i].NoRek);

    write('Nama nasabah   : ');
    readln(Nasabah[i].Nama);

    write('Saldo awal     : Rp');
    readln(Nasabah[i].SaldoAwal);

    write('Setoran        : Rp');
    readln(Nasabah[i].Setoran);

    Nasabah[i].SaldoAkhir :=
      Nasabah[i].SaldoAwal + Nasabah[i].Setoran;
  end;

  writeln;
  writeln('==============================================');
  writeln('       REKAPITULASI DATA NASABAH');
  writeln('==============================================');

  for i := 1 to N do
  begin
    writeln;
    writeln('Nasabah ke-', i);
    writeln('Nomor Rekening : ', Nasabah[i].NoRek);
    writeln('Nama           : ', Nasabah[i].Nama);
    writeln('Saldo Awal     : Rp', Nasabah[i].SaldoAwal);
    writeln('Setoran        : Rp', Nasabah[i].Setoran);
    writeln('Saldo Akhir    : Rp', Nasabah[i].SaldoAkhir);
  end;

  writeln;
  writeln('==============================================');

  readln;
end.