import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/karyawan.dart';
import 'gaji_detail_page.dart';
import 'gaji_providers.dart';

class PenggajianPage extends ConsumerWidget {
  const PenggajianPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final daftarGaji = ref.watch(daftarGajiProvider);
    final penggajian = ref.watch(penggajianProvider);
    final hasil = daftarGaji.value;

    return Scaffold(
      appBar: AppBar(
        title: Text('Penggajian (${penggajian.diproses.length} diproses)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(penggajianProvider.notifier).reset();
              ref.invalidate(daftarGajiProvider);
            },
          ),
        ],
      ),
      body: daftarGaji.when(
        skipLoadingOnRefresh: false,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Error: $error'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.invalidate(daftarGajiProvider),
                child: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
        data: (daftar) => ListView.builder(
          itemCount: daftar.length,
          itemBuilder: (context, index) {
            final karyawan = daftar[index];
            final sudah = penggajian.diproses.contains(karyawan.nik);

            return ListTile(
              title: Text(karyawan.nama),
              subtitle: Text(formatRupiah(karyawan.gajiPokok)),
              trailing: sudah
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : const Icon(Icons.schedule),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => GajiDetailPage(nik: karyawan.nik),
                  ),
                );
              },
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: hasil == null || penggajian.sedangProses
                ? null
                : () {
                    ref.read(penggajianProvider.notifier).prosesSemua(hasil);
                  },
            child: Text(penggajian.sedangProses ? 'Memproses...' : 'Proses Semua'),
          ),
        ),
      ),
    );
  }
}
