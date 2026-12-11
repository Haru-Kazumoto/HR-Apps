import 'package:flutter/material.dart';

import 'latihan61_provider/daftar_karyawan_page.dart';
import 'latihan62_riverpod/penggajian_page.dart';
import 'latihan63_bloc/login_bloc_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _buka(BuildContext context, Widget halaman) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => halaman));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aplikasi HR BAB 6')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.event_available),
            title: const Text('Latihan 6.1 Cuti (Provider)'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _buka(context, const DaftarKaryawanPage()),
          ),
          ListTile(
            leading: const Icon(Icons.payments),
            title: const Text('Latihan 6.2 Penggajian (Riverpod)'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _buka(context, const PenggajianPage()),
          ),
          ListTile(
            leading: const Icon(Icons.login),
            title: const Text('Latihan 6.3 Login (Cubit)'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _buka(context, const LoginBlocPage()),
          ),
        ],
      ),
    );
  }
}
