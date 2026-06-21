import 'dart:io';
import 'dart:math';
import 'kendaraanBbm.dart';
import 'antrian_verifikasi.dart';

List<KendaraanBbm> bacaCSV(String namaFile) {
  List<KendaraanBbm> data = [];

  File file = File(namaFile);

  if (!file.existsSync()) {
    return data;
  }

  List<String> lines = file.readAsLinesSync();

  for (int i = 1; i < lines.length; i++) {
    List<String> kolom = lines[i].split(',');

    data.add(
      KendaraanBbm(
        kolom[0],
        kolom[1],
        kolom[2],
        kolom[3],
        double.parse(kolom[4]),
        double.parse(kolom[5]),
      ),
    );
  }

  return data;
}

void simpanCSV(List<KendaraanBbm> data) {
  String isi =
      "qrCode,namaPemilik,platNomor,merkKendaraan,kapasitasTangki,kuotaBBM\n";

  for (var k in data) {
    isi +=
        "${k.qrCode},${k.namaPemilik},${k.platNomor},${k.merkKendaraan},${k.kapasitasTangki},${k.kuotaBBM}\n";
  }

  File("kendaraan.csv").writeAsStringSync(isi);
  File("backup_kendaraan.csv").writeAsStringSync(isi);
}

String generateQR(List<KendaraanBbm> data) {
  int nomor = data.length + 1;
  return "QR${nomor.toString().padLeft(3, '0')}";
}

void main() {
  List<KendaraanBbm> daftarKendaraan = bacaCSV("kendaraan.csv");

  AntrianVerifikasi antrian = AntrianVerifikasi();

  int pilihan;

  do {
    print("\n===== SISTEM VERIFIKASI BBM =====");
    print("1. Registrasi Kendaraan");
    print("2. Tampilkan Data Kendaraan");
    print("3. Tambah Kendaraan ke Antrian");
    print("4. Proses Verifikasi Kendaraan");
    print("5. Urutkan Data Kendaraan");
    print("6. Tampilkan Antrian");
    print("0. Keluar");

    stdout.write("Pilih menu : ");
    pilihan = int.tryParse(stdin.readLineSync() ?? "") ?? -1;

    switch (pilihan) {
      case 1:
        stdout.write("Nama Pemilik : ");
        String nama = stdin.readLineSync()!;

        stdout.write("Plat Nomor : ");
        String plat = stdin.readLineSync()!;

        bool sudahAda = false;

        for (var k in daftarKendaraan) {
          if (k.platNomor.toLowerCase() == plat.toLowerCase()) {
            print("\nKendaraan sudah terdaftar.");
            print("QR Kendaraan : ${k.qrCode}");

            sudahAda = true;
            break;
          }
        }

        if (sudahAda) break;

        stdout.write("Merk Kendaraan : ");
        String merk = stdin.readLineSync()!;

        stdout.write("Kapasitas Tangki : ");
        double tangki = double.parse(stdin.readLineSync()!);

        stdout.write("Kuota BBM : ");
        double kuota = double.parse(stdin.readLineSync()!);

        String qr = generateQR(daftarKendaraan);

        KendaraanBbm kendaraan = KendaraanBbm(
          qr,
          nama,
          plat,
          merk,
          tangki,
          kuota,
        );

        daftarKendaraan.add(kendaraan);

        simpanCSV(daftarKendaraan);

        print("\nRegistrasi berhasil.");
        print("QR Kendaraan Anda : $qr");

        break;

      case 2:
        if (daftarKendaraan.isEmpty) {
          print("Belum ada data.");
        } else {
          for (var k in daftarKendaraan) {
            k.tampilkanData();
          }
        }
        break;

      case 3:
        stdout.write("Masukkan QR Code : ");
        String qr = stdin.readLineSync()!;

        bool ditemukan = false;

        for (var k in daftarKendaraan) {
          if (k.qrCode == qr) {
            antrian.tambahAntrian(k);

            print("Kendaraan masuk antrian verifikasi.");

            ditemukan = true;
            break;
          }
        }

        if (!ditemukan) {
          print("QR tidak ditemukan.");
        }

        break;

      case 4:
        var kendaraan = antrian.prosesAntrian();

        if (kendaraan == null) {
          print("Antrian kosong.");
          break;
        }

        print("\nMemverifikasi kendaraan ${kendaraan.qrCode}");

        bool serverNormal = Random().nextBool();

        List<KendaraanBbm> sumberData;

        if (serverNormal) {
          print("\nMenghubungi server...");
          print("Server merespons.");

          sumberData = bacaCSV("kendaraan.csv");
        } else {
          print("\nMenghubungi server...");
          print("Server tidak merespons.");
          print("Menggunakan data lokal...");

          sumberData = bacaCSV("backup_kendaraan.csv");
        }

        KendaraanBbm? dataVerifikasi;

        for (var k in sumberData) {
          if (k.qrCode == kendaraan.qrCode) {
            dataVerifikasi = k;
            break;
          }
        }

        if (dataVerifikasi == null) {
          print("Data kendaraan tidak ditemukan.");
          break;
        }

        dataVerifikasi.tampilkanData();

        stdout.write("\nJumlah BBM dibeli (Liter): ");

        double beli = double.parse(stdin.readLineSync()!);

        if (beli > dataVerifikasi.kuotaBBM) {
          print("Kuota BBM tidak mencukupi.");
          break;
        }

        for (var k in daftarKendaraan) {
          if (k.qrCode == dataVerifikasi.qrCode) {
            k.kuotaBBM = k.kuotaBBM - beli;
            break;
          }
        }

        simpanCSV(daftarKendaraan);

        print("Pembelian berhasil.");
        print("Kuota berhasil diperbarui.");

        break;

      case 5:
        print("\n1. Nama Pemilik");
        print("2. Plat Nomor");

        stdout.write("Pilih sorting : ");

        int pilihSort = int.parse(stdin.readLineSync()!);

        if (pilihSort == 1) {
          daftarKendaraan.sort(
            (a, b) => a.namaPemilik.compareTo(b.namaPemilik),
          );
        } else if (pilihSort == 2) {
          daftarKendaraan.sort((a, b) => a.platNomor.compareTo(b.platNomor));
        }

        simpanCSV(daftarKendaraan);

        print("Data berhasil diurutkan.");

        break;

      case 6:
        antrian.tampilkanAntrian();
        break;

      case 0:
        print("Program selesai.");
        break;

      default:
        print("Pilihan tidak valid.");
    }
  } while (pilihan != 0);
}