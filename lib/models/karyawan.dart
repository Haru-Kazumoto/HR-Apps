class Karyawan {
  final String nik;
  final String nama;
  final String divisi;
  final int gajiPokok;

  const Karyawan({
    required this.nik,
    required this.nama,
    required this.divisi,
    required this.gajiPokok,
  });
}

const List<Karyawan> dummyKaryawan = [
  Karyawan(nik: 'K001', nama: 'Andi Pratama', divisi: 'IT', gajiPokok: 8500000),
  Karyawan(nik: 'K002', nama: 'Budi Santoso', divisi: 'Keuangan', gajiPokok: 7200000),
  Karyawan(nik: 'K003', nama: 'Citra Lestari', divisi: 'HRD', gajiPokok: 6800000),
  Karyawan(nik: 'K004', nama: 'Dewi Anggraini', divisi: 'Marketing', gajiPokok: 7000000),
  Karyawan(nik: 'K005', nama: 'Eko Saputra', divisi: 'IT', gajiPokok: 9000000),
  Karyawan(nik: 'K006', nama: 'Fitri Handayani', divisi: 'Keuangan', gajiPokok: 6500000),
  Karyawan(nik: 'K007', nama: 'Gilang Ramadhan', divisi: 'Operasional', gajiPokok: 6000000),
  Karyawan(nik: 'K008', nama: 'Hana Puspita', divisi: 'HRD', gajiPokok: 6700000),
  Karyawan(nik: 'K009', nama: 'Irfan Hakim', divisi: 'Marketing', gajiPokok: 7300000),
  Karyawan(nik: 'K010', nama: 'Joko Susilo', divisi: 'Operasional', gajiPokok: 5800000),
];

Karyawan? cariKaryawan(String nik) {
  for (final k in dummyKaryawan) {
    if (k.nik == nik) return k;
  }
  return null;
}

String formatRupiah(int angka) {
  final teks = angka.toString();
  final hasil = StringBuffer();
  for (int i = 0; i < teks.length; i++) {
    if (i > 0 && (teks.length - i) % 3 == 0) {
      hasil.write('.');
    }
    hasil.write(teks[i]);
  }
  return 'Rp $hasil';
}
