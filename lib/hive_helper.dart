import 'package:hive_flutter/hive_flutter.dart';

class HiveHelper {
  static final Box _box = Hive.box('tugas');

  // ================= GET =================
  static List<Map<String, dynamic>> getTugas({required bool selesai}) {
    final List<Map<String, dynamic>> data = [];

    for (int i = 0; i < _box.length; i++) {
      final raw = _box.getAt(i);
      if (raw == null) continue;

      final Map<String, dynamic> item = Map<String, dynamic>.from(raw);

      if (item['selesai'] == selesai) {
        item['hiveIndex'] = i;
        data.add(item);
      }
    }

    return data;
  }

  // ================= TAMBAH =================
  static Future<void> tambah(Map<String, dynamic> data) async {
    await _box.add({
      'judul': data['judul'],
      'deskripsi': data['deskripsi'] ?? '',
      'deadline': data['deadline'],
      'selesai': data['selesai'] ?? false,
    });
  }

  // ================= UPDATE =================
  static Future<void> update(int index, Map<String, dynamic> data) async {
    if (index < 0 || index >= _box.length) return;

    await _box.putAt(index, {
      'judul': data['judul'],
      'deskripsi': data['deskripsi'] ?? '',
      'deadline': data['deadline'],
      'selesai': data['selesai'] ?? false,
    });
  }

  // ================= SELESAI =================
  static Future<void> tandaiSelesai(int index) async {
    final raw = _box.getAt(index);
    if (raw == null) return;

    final Map<String, dynamic> item = Map<String, dynamic>.from(raw);

    item['selesai'] = true;

    await _box.putAt(index, item);
  }

  // ================= HAPUS =================
  static Future<void> hapus(int index) async {
    if (index < 0 || index >= _box.length) return;
    await _box.deleteAt(index);
  }
}
