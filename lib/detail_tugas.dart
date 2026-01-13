import 'package:flutter/material.dart';
import 'launcher_helper.dart';

class DetailTugas extends StatelessWidget {
  final String judul;
  final String deskripsi;
  final DateTime deadline;

  const DetailTugas({
    super.key,
    required this.judul,
    required this.deskripsi,
    required this.deadline,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Tugas'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ICON
                Center(
                  child: Icon(
                    Icons.assignment,
                    size: 80,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 24),

                // JUDUL
                const Text('Judul Tugas', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 6),
                Text(judul, style: Theme.of(context).textTheme.titleLarge),

                const Divider(height: 40),

                // DESKRIPSI
                const Text('Keterangan', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 6),
                Text(
                  deskripsi.isEmpty ? 'Tidak ada keterangan' : deskripsi,
                  style: const TextStyle(fontSize: 16, height: 1.5),
                ),

                const Divider(height: 40),

                // DEADLINE
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Deadline: ${deadline.toLocal().toString().split(' ')[0]}',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),

                // Whats
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  icon: const Icon(Icons.message),
                  label: const Text('Kirim ke WhatsApp'),
                  onPressed: () async {
                    await LauncherHelper.openWhatsApp(
                      'Pengingat Tugas\nJudul: $judul',
                    );
                  },
                ),

                // BUTTON
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali'),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
