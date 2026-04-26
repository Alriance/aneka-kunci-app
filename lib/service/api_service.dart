import '../model/transaksi.dart';

class ApiService {
  // semua dummy dulu

  static List<Transaksi> getTransaksi() {
    return [
      Transaksi(namaLayanan: "Kunci Motor", harga: 15000, waktu: "08:08"),
    ];
  }
}
