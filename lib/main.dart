import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'providers/task_store.dart';
import 'screens/planner_pages.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TaskStore(),
      child: const RuangTugasApp(),
    ),
  );
}

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) => PlannerShell(child: child),
      routes: [
        GoRoute(
          path: '/',
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: TaskListPage()),
        ),
        GoRoute(
          path: '/add',
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: AddTaskPage()),
        ),
        GoRoute(
          path: '/stats',
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: StatisticsPage()),
        ),
      ],
    ),
  ],
);

class RuangTugasApp extends StatelessWidget {
  const RuangTugasApp({super.key});

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF202641);
    const violet = Color(0xFF6759D6);

    return MaterialApp.router(
      title: 'RuangTugas — Planner Kuliah',
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: violet,
          primary: violet,
          surface: Colors.white,
        ),
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            color: ink,
            fontSize: 26,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
          titleLarge: TextStyle(
            color: ink,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
          titleMedium: TextStyle(
            color: ink,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
          bodyMedium: TextStyle(
            color: Color(0xFF73788D),
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
