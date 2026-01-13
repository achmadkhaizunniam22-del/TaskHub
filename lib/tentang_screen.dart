import 'package:flutter/material.dart';

class TentangScreen extends StatelessWidget {
  const TentangScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: const [
                Icon(Icons.task_alt, size: 70, color: Colors.orange),
                SizedBox(height: 12),
                Text(
                  'TaskHub',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Aplikasi Manajemen Tugas',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'TaskHub adalah aplikasi pencatat dan manajemen tugas '
              'berbasis Flutter dengan penyimpanan lokal menggunakan Hive.\n\n'
              'Fitur utama:\n'
              '• Login lokal\n'
              '• Tambah & edit tugas\n'
              '• Tandai tugas selesai\n'
              '• Riwayat tugas\n'
              '• Profil pengguna\n\n'
              'Aplikasi ini dibuat untuk membantu pengguna '
              'mengelola tugas secara sederhana dan efisien.',
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
