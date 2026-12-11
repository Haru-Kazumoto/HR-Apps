import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/karyawan.dart';
import 'cuti_notifier.dart';

class RingkasanCutiPage extends StatelessWidget {
  const RingkasanCutiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cuti = context.watch<CutiNotifier>();
    final daftar = cuti.pengajuan;

    return Scaffold(
      appBar: AppBar(title: Text('Ringkasan Cuti (${cuti.jumlah})')),
      body: daftar.isEmpty
          ? const Center(child: Text('Belum ada pengajuan cuti'))
          : ListView.builder(
              itemCount: daftar.length,
              itemBuilder: (context, index) {
                final nik = daftar[index];
                final karyawan = cariKaryawan(nik);

                return ListTile(
                  leading: const Icon(Icons.event_available),
                  title: Text(karyawan?.nama ?? nik),
                  subtitle: Text('$nik - ${karyawan?.divisi ?? '-'}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      context.read<CutiNotifier>().batalkan(nik);
                    },
                  ),
                );
              },
            ),
    );
  }
}
