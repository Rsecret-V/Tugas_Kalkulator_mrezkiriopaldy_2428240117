import'dart:io';
import'method_operator.dart';

void main() {
  var kalkulator = Operasi_Kalkulator();
  while(true) {
    try {
      print("============KALKULATOR SEDERHANA============");
      //menginput bilangan pertama
      stdout.write("Masukkan Bilangan Pertama = ");
      double bil1 = double.parse(stdin.readLineSync()!);

      //menginput bilangan kedua
      stdout.write("Masukkan Bilangan Kedua = ");
      double bil2 = double.parse(stdin.readLineSync()!);

      //Menu Tampilan OPERATOR
      print("=====PILIH OPERASI KALKULATOR SEDERHANA=====");
      print("[1] Tambah");
      print("[2] Kurang");
      print("[3] kali");
      print("[4] bagi");

      stdout.write("Pilih operasi yang ingin di jalankan [1,2,3,4] = ");
      String? pilih = stdin.readLineSync();
      double hasil;

      //operasi berdasarkan yang dipilih
      switch(pilih){
        case"1":
          hasil = kalkulator.penambahan(bil1, bil2);
          print("Hasil Penjumlahan dari $bil1 + $bil2 = $hasil");
          break;
        case "2":
          hasil = kalkulator.pengurangan(bil1, bil2);
          print("Hasil Pengurangan dari $bil1 - $bil2 = $hasil");
          break;
        case "3":
          hasil = kalkulator.perkalian(bil1, bil2);
          print("Hasil Perkalian dari $bil1 * $bil2 = $hasil");
          break;
        case "4":
          hasil = kalkulator.pembagian(bil1, bil2);
          print("Hasil Pembagian dari $bil1 / $bil2 = $hasil");
          break;
        default:
          print("Pilihan tidak valid, pilih antara 1-4!");
          continue;
      }
    }
    catch(e){
      print("Input tidak valid: ${e.toString()}");
      continue;
    }
    //pilihan jika ingin mengulang program atau tidak
    stdout.write("Apakah anda ingin mengulang program kalkulator sederhana nya lagi? [Y/T] = ");
    String? ulang = stdin.readLineSync();
    if(ulang?.toLowerCase() == 't'){
      print("Terima Kasih!!!");
      break;
    }
  }
}