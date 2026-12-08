import 'package:flutter_test/flutter_test.dart';
import 'package:planner_tugas_kuliah/models/task.dart';
import 'package:planner_tugas_kuliah/providers/task_store.dart';

void main() {
  group('TaskStore', () {
    test('adds a trimmed task and updates pending count', () {
      final store = TaskStore(initialTasks: []);

      store.addTask(
        title: '  Tugas baru  ',
        category: TaskCategory.kuliah,
        dueDate: DateTime(2025, 6, 10),
      );

      expect(store.tasks, hasLength(1));
      expect(store.tasks.single.title, 'Tugas baru');
      expect(store.pendingCount, 1);
    });

    test('toggles completion and updates counts', () {
      final store = TaskStore(
        initialTasks: [
          PlannerTask(
            id: 'one',
            title: 'Tugas',
            category: TaskCategory.kuliah,
            dueDate: DateTime(2025, 6, 10),
          ),
        ],
      );

      store.toggleTask('one');

      expect(store.tasks.single.isCompleted, isTrue);
      expect(store.completedCount, 1);
      expect(store.pendingCount, 0);
    });

    test('removes a task and ignores unknown ids', () {
      final store = TaskStore(
        initialTasks: [
          PlannerTask(
            id: 'one',
            title: 'Tugas',
            category: TaskCategory.kuliah,
            dueDate: DateTime(2025, 6, 10),
          ),
        ],
      );

      store.removeTask('unknown');
      expect(store.tasks, hasLength(1));

      store.removeTask('one');
      expect(store.tasks, isEmpty);
    });
  });
}
