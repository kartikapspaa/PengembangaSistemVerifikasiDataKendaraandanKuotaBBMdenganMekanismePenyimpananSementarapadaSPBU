abstract class Kendaraan {
  String _qrCode;
  String _namaPemilik;
  String _platNomor;
  String _merkKendaraan;
  double _kapasitasTangki;
  double _kuotaBBM;

  Kendaraan(
    this._qrCode,
    this._namaPemilik,
    this._platNomor,
    this._merkKendaraan,
    this._kapasitasTangki,
    this._kuotaBBM,
  );

  String get qrCode => _qrCode;
  String get namaPemilik => _namaPemilik;
  String get platNomor => _platNomor;
  String get merkKendaraan => _merkKendaraan;
  double get kapasitasTangki => _kapasitasTangki;
  double get kuotaBBM => _kuotaBBM;

  set kuotaBBM(double value) {
    _kuotaBBM = value;
  }

  void tampilkanData();
}