program Soal5;
uses crt;

var
  Saldo, Jumlah: longint;
  Pilihan: integer;

begin
  clrscr;

  Saldo := 500000;

  repeat
    writeln;
    writeln('==============================');
    writeln('     MENU TRANSAKSI BANK');
    writeln('==============================');
    writeln('1. Cek Saldo');
    writeln('2. Setor Tunai');
    writeln('3. Tarik Tunai');
    writeln('4. Keluar');
    writeln('==============================');

    write('Pilih menu (1-4): ');
    readln(Pilihan);

    case Pilihan of

      1:
        begin
          writeln;
          writeln('===== CEK SALDO =====');
          writeln('Saldo Anda: Rp', Saldo);
        end;

      2:
        begin
          writeln;
          writeln('===== SETOR TUNAI =====');

          write('Masukkan nominal setoran: Rp');
          readln(Jumlah);

          if Jumlah > 0 then
          begin
            Saldo := Saldo + Jumlah;
            writeln('Setoran berhasil!');
            writeln('Saldo sekarang: Rp', Saldo);
          end
          else
            writeln('Nominal setoran harus lebih dari 0!');
        end;

      3:
        begin
          writeln;
          writeln('===== TARIK TUNAI =====');

          write('Masukkan nominal penarikan: Rp');
          readln(Jumlah);

          if Jumlah <= 0 then
            writeln('Nominal penarikan harus lebih dari 0!')
          else if Jumlah <= Saldo then
          begin
            Saldo := Saldo - Jumlah;
            writeln('Penarikan berhasil!');
            writeln('Saldo sekarang: Rp', Saldo);
          end
          else
          begin
            writeln('Transaksi gagal!');
            writeln('Saldo tidak mencukupi.');
            writeln('Saldo tersedia: Rp', Saldo);
          end;
        end;

      4:
        begin
          writeln;
          writeln('Terima kasih telah menggunakan layanan kami.');
        end;

      else
        begin
          writeln;
          writeln('Pilihan tidak valid! Pilih menu 1-4.');
        end;

    end;

  until Pilihan = 4;

  readln;
end.