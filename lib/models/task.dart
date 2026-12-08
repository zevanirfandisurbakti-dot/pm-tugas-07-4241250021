enum TaskCategory { kuliah, proyek, pribadi }

extension TaskCategoryLabel on TaskCategory {
  String get label {
    switch (this) {
      case TaskCategory.kuliah:
        return 'Kuliah';
      case TaskCategory.proyek:
        return 'Proyek';
      case TaskCategory.pribadi:
        return 'Pribadi';
    }
  }
}

class PlannerTask {
  const PlannerTask({
    required this.id,
    required this.title,
    required this.category,
    required this.dueDate,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final TaskCategory category;
  final DateTime dueDate;
  final bool isCompleted;

  PlannerTask copyWith({bool? isCompleted}) {
    return PlannerTask(
      id: id,
      title: title,
      category: category,
      dueDate: dueDate,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
