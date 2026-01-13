import 'package:flutter/material.dart';

class RiwayatScreen extends StatelessWidget {
  final List<Map<String, dynamic>> selesai;

  const RiwayatScreen({super.key, required this.selesai});

  @override
  Widget build(BuildContext context) {
    // ================= EMPTY STATE =================
    if (selesai.isEmpty) {
      return const Center(
        child: Text(
          'Belum ada tugas yang selesai',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }

    // ================= LIST RIWAYAT =================
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: selesai.length,
      separatorBuilder: (_, __) => const SizedBox(height: 6),
      itemBuilder: (context, index) {
        final t = selesai[index];

        final String judul = t['judul'] ?? '-';
        final String deskripsi = t['deskripsi'] ?? '';
        final String? deadlineStr = t['deadline'];

        final DateTime? deadline = deadlineStr != null
            ? DateTime.tryParse(deadlineStr)
            : null;

        return Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            leading: const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 36,
            ),
            title: Text(
              judul,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (deskripsi.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      deskripsi,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                const SizedBox(height: 4),
                Text(
                  deadline != null
                      ? 'Deadline: ${deadline.toLocal().toString().split(' ')[0]}'
                      : 'Deadline: -',
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
            trailing: const Icon(Icons.history, color: Colors.orange, size: 28),
          ),
        );
      },
    );
  }
}
