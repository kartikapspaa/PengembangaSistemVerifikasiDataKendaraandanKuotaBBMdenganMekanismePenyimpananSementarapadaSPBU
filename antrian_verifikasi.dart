import 'kendaraanBbm.dart';

class AntrianVerifikasi {
  Map<int, KendaraanBbm> _antrian = {};

  int front = 0;
  int rear = -1;
  int maxQueue = 100;

  bool isEmpty() {
    return rear == -1 && front == 0;
  }

  bool isFull() {
    return rear == maxQueue - 1;
  }

  void tambahAntrian(KendaraanBbm kendaraan) {
    if (isFull()) {
      print("Antrian penuh.");
    } else {
      rear++;
      _antrian[rear] = kendaraan;
    }
  }

  KendaraanBbm? prosesAntrian() {
    if (isEmpty()) {
      return null;
    }

    KendaraanBbm? data = _antrian[front];

    for (int i = front; i < rear; i++) {
      _antrian[i] = _antrian[i + 1]!;
    }

    _antrian.remove(rear);
    rear--;

    return data;
  }

  bool get kosong => isEmpty();

  int get panjang => rear + 1;

  void tampilkanAntrian() {
    if (isEmpty()) {
      print("Antrian kosong.");
      return;
    }

    print("\n===== ANTRIAN VERIFIKASI =====");

    int nomor = 1;

    for (int i = front; i <= rear; i++) {
      KendaraanBbm kendaraan = _antrian[i]!;

      print(
        "$nomor. ${kendaraan.qrCode} - ${kendaraan.namaPemilik}",
      );

      nomor++;
    }
  }
}