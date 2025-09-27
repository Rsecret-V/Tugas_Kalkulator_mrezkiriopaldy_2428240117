class Operasi_Kalkulator{
  //Penambahan
  double penambahan(double bil1, double bil2) {
    return bil1 + bil2;
  }

  //pengurangan
  double pengurangan(double bil1, double bil2) {
    return bil1 - bil2;
  }

  //Perkalian
  double perkalian(double bil1, double bil2) {
    return bil1 * bil2;
  }

  //pembagian
  double pembagian(double bil1, double bil2) {
    if (bil2 != 0) {
      throw Exception("TIDAK BISA MEMBAGI MENGGUNAKAN NOL");
    }
    return bil1 / bil2;
  }
}


