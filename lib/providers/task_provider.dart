import 'package:flutter/material.dart';
import '../models/task.dart';

/// Provider yang mengelola state daftar tugas (To-Do List).
///
/// Menggunakan [ChangeNotifier] sebagai bagian dari paket `provider`.
/// Setiap kali data berubah, [notifyListeners] dipanggil agar
/// widget yang men-subscribe (Consumer/Provider.of) otomatis
/// melakukan rebuild.
class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];

  /// Daftar tugas (read-only) yang bisa diakses oleh UI
  List<Task> get tasks => List.unmodifiable(_tasks);

  /// Jumlah tugas yang belum selesai
  int get totalTasks => _tasks.length;

  /// Menambahkan tugas baru ke dalam daftar
  void addTask(String title) {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) return;

    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: trimmedTitle,
    );

    _tasks.add(newTask);
    notifyListeners();
  }

  /// Mengubah status selesai/belum selesai dari sebuah tugas
  void toggleTaskStatus(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index].isDone = !_tasks[index].isDone;
      notifyListeners();
    }
  }

  /// Menghapus satu tugas berdasarkan id
  void removeTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }

  /// Menghapus SELURUH tugas dalam daftar
  void clearAllTasks() {
    _tasks.clear();
    notifyListeners();
  }
}
