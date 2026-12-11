import 'package:aplikasi_hr/latihan62_riverpod/gaji_providers.dart';
import 'package:aplikasi_hr/models/karyawan.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('state awal belum ada yang diproses', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final state = container.read(penggajianProvider);

    expect(state.diproses, isEmpty);
    expect(state.sedangProses, false);
  });

  test('prosesSemua menandai semua karyawan', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container.read(penggajianProvider.notifier).prosesSemua(dummyKaryawan);

    final state = container.read(penggajianProvider);
    expect(state.diproses.length, 10);
    expect(state.diproses.contains('K001'), true);
    expect(state.sedangProses, false);
  });

  test('prosesSemua membuat objek state baru', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final awal = container.read(penggajianProvider);
    await container
        .read(penggajianProvider.notifier)
        .prosesSemua(dummyKaryawan.take(2).toList());
    final akhir = container.read(penggajianProvider);

    expect(identical(awal, akhir), false);
    expect(awal.diproses, isEmpty);
    expect(akhir.diproses.length, 2);
  });

  test('reset mengosongkan data yang sudah diproses', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final notifier = container.read(penggajianProvider.notifier);
    await notifier.prosesSemua(dummyKaryawan.take(3).toList());
    notifier.reset();

    expect(container.read(penggajianProvider).diproses, isEmpty);
  });
}
