import 'dart:math';

import '../models/karyawan.dart';

class GajiApi {
  Future<List<Karyawan>> fetchDaftarGaji() async {
    await Future.delayed(const Duration(seconds: 2));
    if (Random().nextInt(4) == 0) {
      throw Exception('Gagal memuat data gaji');
    }
    return dummyKaryawan;
  }

  Future<Karyawan> fetchDetail(String nik) async {
    await Future.delayed(const Duration(seconds: 1));
    final karyawan = cariKaryawan(nik);
    if (karyawan == null) {
      throw Exception('Karyawan $nik tidak ditemukan');
    }
    return karyawan;
  }
}
