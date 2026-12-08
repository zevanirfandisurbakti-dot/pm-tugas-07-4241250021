import 'package:flutter/foundation.dart';

import '../models/task.dart';

class TaskStore extends ChangeNotifier {
  TaskStore({List<PlannerTask>? initialTasks})
      : _tasks = initialTasks ?? _sampleTasks();

  final List<PlannerTask> _tasks;

  List<PlannerTask> get tasks => List.unmodifiable(_tasks);

  int get completedCount => _tasks.where((task) => task.isCompleted).length;

  int get pendingCount => _tasks.length - completedCount;

  void addTask({
    required String title,
    required TaskCategory category,
    required DateTime dueDate,
  }) {
    _tasks.insert(
      0,
      PlannerTask(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title.trim(),
        category: category,
        dueDate: dueDate,
      ),
    );
    notifyListeners();
  }

  void toggleTask(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index == -1) return;
    _tasks[index] = _tasks[index].copyWith(
      isCompleted: !_tasks[index].isCompleted,
    );
    notifyListeners();
  }

  void removeTask(String id) {
    final oldLength = _tasks.length;
    _tasks.removeWhere((task) => task.id == id);
    if (_tasks.length != oldLength) notifyListeners();
  }
}

List<PlannerTask> _sampleTasks() {
  final today = DateTime.now();
  return [
    PlannerTask(
      id: 'task-1',
      title: 'Rangkuman Sistem Operasi',
      category: TaskCategory.kuliah,
      dueDate: today.add(const Duration(days: 1)),
    ),
    PlannerTask(
      id: 'task-2',
      title: 'Desain UI aplikasi mobile',
      category: TaskCategory.proyek,
      dueDate: today.add(const Duration(days: 2)),
    ),
    PlannerTask(
      id: 'task-3',
      title: 'Baca materi basis data',
      category: TaskCategory.kuliah,
      dueDate: today.add(const Duration(days: 3)),
      isCompleted: true,
    ),
    PlannerTask(
      id: 'task-4',
      title: 'Kumpulkan referensi penelitian',
      category: TaskCategory.proyek,
      dueDate: today.add(const Duration(days: 5)),
    ),
    PlannerTask(
      id: 'task-5',
      title: 'Atur jadwal belajar mingguan',
      category: TaskCategory.pribadi,
      dueDate: today.add(const Duration(days: 6)),
    ),
  ];
}
