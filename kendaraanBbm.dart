import 'kendaraan.dart';

class KendaraanBbm extends Kendaraan {
  KendaraanBbm(
    String qrCode,
    String namaPemilik,
    String platNomor,
    String merkKendaraan,
    double kapasitasTangki,
    double kuotaBBM,
  ) : super(
          qrCode,
          namaPemilik,
          platNomor,
          merkKendaraan,
          kapasitasTangki,
          kuotaBBM,
        );

  @override
  void tampilkanData() {
    print("\n===== DATA KENDARAAN =====");
    print("QR Code           : $qrCode");
    print("Nama Pemilik      : $namaPemilik");
    print("Plat Nomor        : $platNomor");
    print("Merk Kendaraan    : $merkKendaraan");
    print("Kapasitas Tangki  : $kapasitasTangki Liter");
    print("Sisa Kuota BBM    : $kuotaBBM Liter");
  }
}