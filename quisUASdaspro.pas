
program RestoCashier;
uses crt;
const
  MaksMenu = 5;
  DiskonMinimal = 100000;
  PersenDiskon = 5;

type
  DataMenu = record
    nama : string[30];
    harga : longint;
  end;

var
  menu : array[1..MaksMenu] of DataMenu;
  pesanan : array[1..MaksMenu] of integer;
  i, pilihan, jumlah : integer;
  uang, kembalian : longint;
  namaPelanggan : string[40];
  nomorMeja : integer;
  total, diskon, totalBayar : longint;


procedure isiMenu;
begin
  menu[1].nama := 'Nasi Goreng'; menu[1].harga := 18000;
  menu[2].nama := 'Ayam Geprek'; menu[2].harga := 20000;
  menu[3].nama := 'Mie Goreng'; menu[3].harga := 15000;
  menu[4].nama := 'Es Teh'; menu[4].harga := 5000;
  menu[5].nama := 'Jus Jeruk'; menu[5].harga := 8000;
end;

procedure tampilMenu;
var
  i : integer;
begin
  writeln('========= DAFTAR MENU =========');
  for i := 1 to MaksMenu do
  begin
    writeln(i, '. ', menu[i].nama, ' - Rp', menu[i].harga);
  end;
  writeln('0. Selesai memesan');
  writeln('===============================');
end;


function hitungSubtotal(indeks : integer) : longint;
begin
  hitungSubtotal := menu[indeks].harga * pesanan[indeks];
end;
function hitungTotal : longint;
var
  i : integer;
  hasil : longint;

begin
  hasil := 0;
  for i := 1 to MaksMenu do
  begin
    hasil := hasil + hitungSubtotal(i);
  end;
  hitungTotal := hasil;
end;


function hitungDiskon(nilai : longint) : longint;
begin
  if nilai >= DiskonMinimal then
    hitungDiskon := nilai * PersenDiskon div 100
  else
    hitungDiskon := 0;
end;

procedure inputIdentitas;
begin
  writeln('===== IDENTITAS PELANGGAN =====');
  write('Nama pelanggan : ');
  readln(namaPelanggan);
  repeat
    write('Nomor meja (1-20): ');
    readln(nomorMeja);
    if (nomorMeja < 1) or (nomorMeja > 20) then
      writeln('Nomor meja harus 1 sampai 20.');
  until (nomorMeja >= 1) and (nomorMeja <= 20);
  writeln;
end;


procedure inputPesanan;
begin
  repeat
    tampilMenu;
    write('Pilih menu: ');
    readln(pilihan);
    if (pilihan >= 1) and (pilihan <= MaksMenu) then
    begin
      write('Jumlah pesanan: ');
      readln(jumlah);

      if jumlah > 0 then
      begin
        pesanan[pilihan] := pesanan[pilihan] + jumlah;
        writeln('Pesanan berhasil ditambahkan!');
      end

      else
        writeln('Jumlah harus lebih dari nol!');
    end

    else if pilihan <> 0 then
      writeln('Pilihan tidak tersedia!');
    writeln;
  until pilihan = 0;
end;


procedure tampilRingkasan;
var
  i : integer;
begin
  writeln;
  writeln('======= RINGKASAN PESANAN =======');
  for i := 1 to MaksMenu do
  begin
    if pesanan[i] > 0 then
    begin
      writeln(menu[i].nama, ' x ', pesanan[i]);
      writeln('Subtotal: Rp', hitungSubtotal(i));
    end;
  end;


  writeln('---------------------------------');
  writeln('Total awal : Rp', total);
  writeln('Diskon     : Rp', diskon);
  writeln('Total bayar: Rp', totalBayar);
  writeln('=================================');
end;

procedure cetakStruk;
var
  i : integer;
begin
  writeln;
  writeln('========== STRUK RESTORAN ==========');
  writeln('Nama pelanggan : ', namaPelanggan);
  writeln('Nomor meja     : ', nomorMeja);
  writeln('------------------------------------');
  writeln('Daftar pesanan:');

  for i := 1 to MaksMenu do
  begin
    if pesanan[i] > 0 then
    begin
      writeln(menu[i].nama);
      writeln(pesanan[i], ' x Rp', menu[i].harga,
        ' = Rp', hitungSubtotal(i));
    end;
  end;

  writeln('------------------------------------');
  writeln('Total awal : Rp', total);
  writeln('Diskon     : Rp', diskon);
  writeln('Total Bayar: Rp', totalBayar);
end;


procedure pembayaran;
begin
  repeat
    write('Masukkan uang pembayaran: Rp');
    readln(uang);

    if uang < totalBayar then
      writeln('Uang tidak mencukupi!');
  until uang >= totalBayar;
  kembalian := uang - totalBayar;
  writeln('Uang Bayar : Rp', uang);
  writeln('Kembalian  : Rp', kembalian);
  writeln('====================================');
  writeln('Terima kasih telah berbelanja!');
end;

procedure prosesTransaksi;
begin
  total := hitungTotal;
  diskon := hitungDiskon(total);
  totalBayar := total - diskon;

  if total > 0 then
  begin
    tampilRingkasan;
    cetakStruk;
    pembayaran;
  end

  else
    writeln('Tidak ada pesanan.');
end;


procedure inisialisasiPesanan;
var
  i : integer;
begin
  for i := 1 to MaksMenu do
    pesanan[i] := 0;
end;


procedure tampilJudul;
begin
  writeln('================================');
  writeln('       RESTO CASHIER SYSTEM');
  writeln('================================');
  writeln('Diskon 5% untuk transaksi minimal');
  writeln('Rp', DiskonMinimal);
  writeln;
end;

begin
  clrscr;
  isiMenu;
  inisialisasiPesanan;
  tampilJudul;
  inputIdentitas;
  inputPesanan;
  prosesTransaksi;
  writeln;
  writeln('Tekan ENTER untuk keluar...');
  readln;
end.

