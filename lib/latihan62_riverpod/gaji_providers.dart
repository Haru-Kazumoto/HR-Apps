import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/karyawan.dart';
import 'gaji_api.dart';

final gajiApiProvider = Provider<GajiApi>((ref) => GajiApi());

final daftarGajiProvider = FutureProvider<List<Karyawan>>((ref) {
  return ref.watch(gajiApiProvider).fetchDaftarGaji();
});

final gajiDetailProvider = FutureProvider.family<Karyawan, String>((ref, nik) {
  return ref.watch(gajiApiProvider).fetchDetail(nik);
});

class PenggajianState {
  final Set<String> diproses;
  final bool sedangProses;

  const PenggajianState({this.diproses = const {}, this.sedangProses = false});

  PenggajianState copyWith({Set<String>? diproses, bool? sedangProses}) {
    return PenggajianState(
      diproses: diproses ?? this.diproses,
      sedangProses: sedangProses ?? this.sedangProses,
    );
  }
}

class PenggajianNotifier extends Notifier<PenggajianState> {
  @override
  PenggajianState build() => const PenggajianState();

  Future<void> prosesSemua(List<Karyawan> daftar) async {
    state = state.copyWith(sedangProses: true);
    for (final karyawan in daftar) {
      await Future.delayed(const Duration(milliseconds: 300));
      if (!ref.mounted) return;
      state = state.copyWith(diproses: {...state.diproses, karyawan.nik});
    }
    state = state.copyWith(sedangProses: false);
  }

  void reset() {
    state = const PenggajianState();
  }
}

final penggajianProvider =
    NotifierProvider<PenggajianNotifier, PenggajianState>(
      PenggajianNotifier.new,
    );
