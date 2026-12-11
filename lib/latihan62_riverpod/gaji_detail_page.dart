import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/karyawan.dart';
import 'gaji_providers.dart';

class GajiDetailPage extends ConsumerWidget {
  final String nik;

  const GajiDetailPage({super.key, required this.nik});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(gajiDetailProvider(nik));
    final sudah = ref.watch(
      penggajianProvider.select((state) => state.diproses.contains(nik)),
    );

    return Scaffold(
      appBar: AppBar(title: Text('Detail Gaji $nik')),
      body: detail.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(child: Text('Error: $error')),
        data: (karyawan) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                karyawan.nama,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text('NIK: ${karyawan.nik}'),
              Text('Divisi: ${karyawan.divisi}'),
              Text('Gaji Pokok: ${formatRupiah(karyawan.gajiPokok)}'),
              const SizedBox(height: 16),
              Row(
                children: [
                  sudah
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : const Icon(Icons.schedule),
                  const SizedBox(width: 8),
                  Text(sudah ? 'Sudah diproses' : 'Belum diproses'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
