/// Model sederhana untuk satu item tugas (To-Do)
class Task {
  final String id;
  final String title;
  bool isDone;

  Task({
    required this.id,
    required this.title,
    this.isDone = false,
  });
}
