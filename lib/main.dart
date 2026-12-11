import 'package:flutter/material.dart';

void main() {
  runApp(const AplikasiHR());
}

class AplikasiHR extends StatelessWidget {
  const AplikasiHR({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Aplikasi HR',
      home: Scaffold(body: Center(child: Text('Aplikasi HR BAB 6'))),
    );
  }
}
