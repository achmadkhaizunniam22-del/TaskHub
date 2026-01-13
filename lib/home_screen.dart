import 'package:flutter/material.dart';
import 'detail_tugas.dart';
import 'profile_screen.dart';
import 'riwayat_screen.dart';
import 'hive_helper.dart';
import 'tentang_screen.dart';

class HomeScreen extends StatefulWidget {
  final String username;
  final String password;

  const HomeScreen({super.key, required this.username, required this.password});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  List<Map<String, dynamic>> tugas = [];
  List<Map<String, dynamic>> selesai = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadTugas();
  }

  // ================= LOAD =================
  void loadTugas() {
    setState(() {
      tugas = HiveHelper.getTugas(selesai: false);
      selesai = HiveHelper.getTugas(selesai: true);
      isLoading = false;
    });
  }

  // ================= HAPUS =================
  void hapusTugas(int hiveIndex) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Tugas'),
        content: const Text('Yakin ingin menghapus tugas ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () async {
              await HiveHelper.hapus(hiveIndex);
              if (!mounted) return;
              Navigator.pop(context);
              loadTugas();
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // ================= TAMBAH / EDIT =================
  Future<void> tambahAtauEditTugas({Map<String, dynamic>? editTugas}) async {
    final judulC = TextEditingController(text: editTugas?['judul'] ?? '');
    final deskC = TextEditingController(text: editTugas?['deskripsi'] ?? '');

    DateTime? deadline = editTugas?['deadline'] != null
        ? DateTime.parse(editTugas!['deadline'])
        : null;

    await showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialog) {
            return AlertDialog(
              title: Text(editTugas == null ? 'Tambah Tugas' : 'Edit Tugas'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: judulC,
                    decoration: const InputDecoration(labelText: 'Judul Tugas'),
                  ),
                  TextField(
                    controller: deskC,
                    decoration: const InputDecoration(labelText: 'Keterangan'),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.date_range),
                    label: Text(
                      deadline == null
                          ? 'Pilih Deadline'
                          : deadline!.toLocal().toString().split(' ')[0],
                    ),
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate: deadline ?? DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2030),
                      );
                      if (picked != null) {
                        setDialog(() => deadline = picked);
                      }
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Batal'),
                ),
                TextButton(
                  onPressed: () async {
                    if (judulC.text.isEmpty || deadline == null) return;

                    final data = {
                      'judul': judulC.text,
                      'deskripsi': deskC.text,
                      'deadline': deadline!.toIso8601String(), // 🔑 FIX
                      'selesai': editTugas?['selesai'] ?? false,
                    };

                    if (editTugas == null) {
                      await HiveHelper.tambah(data);
                    } else {
                      await HiveHelper.update(editTugas['hiveIndex'], data);
                    }

                    if (!mounted) return;
                    Navigator.pop(ctx);
                    loadTugas();
                  },
                  child: const Text('Simpan'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ================= TAB TUGAS =================
  Widget tabTugas() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (tugas.isEmpty) {
      return const Center(child: Text('Belum ada tugas'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: tugas.length,
      itemBuilder: (c, i) {
        final t = tugas[i];
        final deadline = DateTime.parse(t['deadline']);

        return Card(
          child: ListTile(
            leading: const Icon(Icons.assignment, color: Colors.orange),
            title: Text(t['judul']),
            subtitle: Text(
              'Deadline: ${deadline.toLocal().toString().split(' ')[0]}',
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailTugas(
                  judul: t['judul'],
                  deskripsi: t['deskripsi'],
                  deadline: deadline,
                ),
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.check_circle, color: Colors.green),
                  onPressed: () async {
                    await HiveHelper.tandaiSelesai(t['hiveIndex']);
                    loadTugas();
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => tambahAtauEditTugas(editTugas: t),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => hapusTugas(t['hiveIndex']),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      tabTugas(),
      RiwayatScreen(selesai: selesai),
      ProfileScreen(username: widget.username, password: widget.password),
      const TentangScreen(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('TaskHub')),
      body: pages[index],
      floatingActionButton: index == 0
          ? FloatingActionButton(
              onPressed: () => tambahAtauEditTugas(),
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.task), label: 'Tugas'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Riwayat'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Tentang'),
        ],
      ),
    );
  }
}
