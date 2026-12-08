import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/task.dart';
import '../providers/task_store.dart';

const _violet = Color(0xFF6759D6);
const _ink = Color(0xFF202641);
const _muted = Color(0xFF85899B);
const _line = Color(0xFFE9EAF0);

class PlannerShell extends StatelessWidget {
  const PlannerShell({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 760;
        return Scaffold(
          body: SafeArea(
            child: Row(
              children: [
                if (!compact) const _SideNavigation(),
                Expanded(
                  child: Column(
                    children: [
                      if (compact) const _CompactHeader(),
                      Expanded(
                        child: Align(
                          alignment: Alignment.topCenter,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1180),
                            child: child,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: compact ? const _CompactNavigation() : null,
        );
      },
    );
  }
}

class _SideNavigation extends StatelessWidget {
  const _SideNavigation();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 244,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: _line)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 28, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: _violet,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.check_rounded,
                    color: Colors.white, size: 23),
              ),
              const SizedBox(width: 11),
              const Text(
                'RuangTugas',
                style: TextStyle(
                  color: _ink,
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 48),
          const Padding(
            padding: EdgeInsets.only(left: 12, bottom: 12),
            child: Text(
              'MENU UTAMA',
              style: TextStyle(
                color: _muted,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
          ),
          _NavItem(
            path: '/',
            icon: Icons.grid_view_rounded,
            label: 'Daftar tugas',
          ),
          _NavItem(
            path: '/add',
            icon: Icons.add_circle_outline_rounded,
            label: 'Tambah tugas',
          ),
          _NavItem(
            path: '/stats',
            icon: Icons.insert_chart_outlined_rounded,
            label: 'Statistik',
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F2FF),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lightbulb_outline_rounded,
                    color: _violet, size: 21),
                SizedBox(height: 10),
                Text(
                  'Sedikit demi sedikit, tugas selesai.',
                  style: TextStyle(
                    color: _ink,
                    fontSize: 12,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'PERTEMUAN 07  ·  FLUTTER',
            style: TextStyle(
              color: _muted,
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.path,
    required this.icon,
    required this.label,
  });

  final String path;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final selected = GoRouterState.of(context).uri.path == path;
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Material(
        color: selected ? const Color(0xFFF0EEFF) : Colors.transparent,
        borderRadius: BorderRadius.circular(11),
        child: InkWell(
          onTap: () => context.go(path),
          borderRadius: BorderRadius.circular(11),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                Icon(icon, size: 19, color: selected ? _violet : _muted),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: TextStyle(
                    color: selected ? _violet : const Color(0xFF646A7D),
                    fontSize: 13,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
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

class _CompactHeader extends StatelessWidget {
  const _CompactHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: const Row(
        children: [
          Icon(Icons.check_circle_rounded, color: _violet, size: 25),
          SizedBox(width: 9),
          Text(
            'RuangTugas',
            style: TextStyle(
              color: _ink,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactNavigation extends StatelessWidget {
  const _CompactNavigation();

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final selected = path == '/add' ? 1 : (path == '/stats' ? 2 : 0);
    return NavigationBar(
      selectedIndex: selected,
      onDestinationSelected: (index) {
        context.go(index == 1 ? '/add' : (index == 2 ? '/stats' : '/'));
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.grid_view_rounded),
          label: 'Tugas',
        ),
        NavigationDestination(
          icon: Icon(Icons.add_circle_outline_rounded),
          label: 'Tambah',
        ),
        NavigationDestination(
          icon: Icon(Icons.insert_chart_outlined_rounded),
          label: 'Statistik',
        ),
      ],
    );
  }
}

class TaskListPage extends StatefulWidget {
  const TaskListPage({super.key});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
  String _filter = 'Semua';

  @override
  Widget build(BuildContext context) {
    final store = context.watch<TaskStore>();
    final tasks = store.tasks.where((task) {
      if (_filter == 'Belum selesai') return !task.isCompleted;
      if (_filter == 'Selesai') return task.isCompleted;
      return true;
    }).toList()
      ..sort((a, b) => a.dueDate.compareTo(b.dueDate));
    final width = MediaQuery.sizeOf(context).width;
    final horizontal = width < 600 ? 20.0 : 42.0;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(horizontal, 30, horizontal, 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PageHeading(
            eyebrow: _todayLabel(context),
            title: 'Daftar tugas',
            subtitle: 'Atur prioritasmu, satu tugas dalam satu waktu.',
            trailing: FilledButton.icon(
              onPressed: () => context.go('/add'),
              icon: const Icon(Icons.add_rounded, size: 19),
              label: const Text('Tugas baru'),
            ),
          ),
          const SizedBox(height: 26),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth < 580 ? 1 : 3;
              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [
                  _SummaryCard(
                    width: _cardWidth(constraints.maxWidth, columns),
                    icon: Icons.assignment_outlined,
                    label: 'Total tugas',
                    value: '${store.tasks.length}',
                    tint: const Color(0xFFEDEAFF),
                    iconColor: _violet,
                  ),
                  _SummaryCard(
                    width: _cardWidth(constraints.maxWidth, columns),
                    icon: Icons.pending_actions_rounded,
                    label: 'Belum selesai',
                    value: '${store.pendingCount}',
                    tint: const Color(0xFFFFF1DF),
                    iconColor: const Color(0xFFE69A3A),
                  ),
                  _SummaryCard(
                    width: _cardWidth(constraints.maxWidth, columns),
                    icon: Icons.task_alt_rounded,
                    label: 'Selesai',
                    value: '${store.completedCount}',
                    tint: const Color(0xFFE2F5EF),
                    iconColor: const Color(0xFF36A884),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Tugas kamu', style: TextStyle(
                color: _ink, fontSize: 18, fontWeight: FontWeight.w700,
              )),
              Text(
                '${tasks.length} tugas',
                style: const TextStyle(color: _muted, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['Semua', 'Belum selesai', 'Selesai'].map((filter) {
              return FilterChip(
                label: Text(filter),
                selected: _filter == filter,
                showCheckmark: false,
                onSelected: (_) => setState(() => _filter = filter),
                backgroundColor: Colors.white,
                selectedColor: const Color(0xFFEDEAFF),
                side: BorderSide(
                  color: _filter == filter ? _violet : _line,
                ),
                labelStyle: TextStyle(
                  color: _filter == filter ? _violet : const Color(0xFF676D80),
                  fontSize: 12,
                  fontWeight:
                      _filter == filter ? FontWeight.w700 : FontWeight.w500,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 13),
          if (tasks.isEmpty)
            _EmptyTasks(filter: _filter)
          else
            ...tasks.map((task) => _TaskTile(task: task)),
        ],
      ),
    );
  }
}

class _PageHeading extends StatelessWidget {
  const _PageHeading({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      runSpacing: 16,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              eyebrow.toUpperCase(),
              style: const TextStyle(
                color: _muted,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.15,
              ),
            ),
            const SizedBox(height: 7),
            Text(title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 5),
            Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.width,
    required this.icon,
    required this.label,
    required this.value,
    required this.tint,
    required this.iconColor,
  });

  final double width;
  final IconData icon;
  final String label;
  final String value;
  final Color tint;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _line),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: tint,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 21),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: _muted, fontSize: 12)),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 23,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskTile extends StatelessWidget {
  const _TaskTile({required this.task});

  final PlannerTask task;

  @override
  Widget build(BuildContext context) {
    final store = context.read<TaskStore>();
    final date = MaterialLocalizations.of(context).formatShortDate(task.dueDate);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _line),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
        child: Row(
          children: [
            Checkbox(
              value: task.isCompleted,
              onChanged: (_) => store.toggleTask(task.id),
              activeColor: _violet,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            const SizedBox(width: 7),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: task.isCompleted ? _muted : _ink,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Wrap(
                    spacing: 9,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _CategoryTag(category: task.category),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.schedule_rounded,
                              color: _muted, size: 13),
                          const SizedBox(width: 4),
                          Text(
                            'Tenggat $date',
                            style: const TextStyle(color: _muted, fontSize: 11),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            PopupMenuButton<String>(
              tooltip: 'Opsi tugas',
              icon: const Icon(Icons.more_horiz_rounded,
                  color: _muted, size: 21),
              onSelected: (value) {
                if (value == 'delete') store.removeTask(task.id);
              },
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete_outline_rounded,
                          color: Color(0xFFD25E69), size: 19),
                      SizedBox(width: 9),
                      Text('Hapus tugas'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTag extends StatelessWidget {
  const _CategoryTag({required this.category});

  final TaskCategory category;

  @override
  Widget build(BuildContext context) {
    final color = category == TaskCategory.kuliah
        ? _violet
        : (category == TaskCategory.proyek
            ? const Color(0xFF268D82)
            : const Color(0xFFE2953D));
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        category.label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _EmptyTasks extends StatelessWidget {
  const _EmptyTasks({required this.filter});

  final String filter;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 45, horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _line),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          const Icon(Icons.inbox_outlined, color: _violet, size: 36),
          const SizedBox(height: 12),
          Text(
            filter == 'Semua' ? 'Belum ada tugas' : 'Tidak ada tugas di sini',
            style: const TextStyle(
                color: _ink, fontSize: 15, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 5),
          const Text(
            'Tambahkan tugas baru untuk mulai mengatur jadwalmu.',
            textAlign: TextAlign.center,
            style: TextStyle(color: _muted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  TaskCategory _category = TaskCategory.kuliah;
  late DateTime _dueDate;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _dueDate = DateTime.now().add(const Duration(days: 3));
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _dueDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 3)),
      helpText: 'Pilih tenggat tugas',
    );
    if (selected != null && mounted) setState(() => _dueDate = selected);
  }

  void _saveTask() {
    if (!_formKey.currentState!.validate()) return;
    context.read<TaskStore>().addTask(
          title: _titleController.text,
          category: _category,
          dueDate: _dueDate,
        );
    context.go('/');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tugas berhasil ditambahkan')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontal = width < 600 ? 20.0 : 42.0;
    final date = MaterialLocalizations.of(context).formatMediumDate(_dueDate);

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(horizontal, 30, horizontal, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PageHeading(
            eyebrow: 'Rencanakan dengan baik',
            title: 'Tambah tugas',
            subtitle: 'Catat tugas baru agar tidak ada yang terlewat.',
          ),
          const SizedBox(height: 26),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(width < 600 ? 20 : 30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: _line),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Detail tugas', style: TextStyle(
                        color: _ink, fontSize: 17, fontWeight: FontWeight.w700,
                      )),
                      const SizedBox(height: 5),
                      const Text(
                        'Isi informasi dasar untuk tugasmu.',
                        style: TextStyle(color: _muted, fontSize: 12),
                      ),
                      const SizedBox(height: 24),
                      const _FieldLabel('Nama tugas'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _titleController,
                        autofocus: true,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: _inputDecoration(
                          hint: 'Contoh: Laporan praktikum pemrograman',
                          icon: Icons.edit_note_rounded,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Nama tugas tidak boleh kosong';
                          }
                          if (value.trim().length < 3) {
                            return 'Masukkan setidaknya 3 karakter';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 19),
                      const _FieldLabel('Kategori'),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<TaskCategory>(
                        initialValue: _category,
                        decoration: _inputDecoration(
                          hint: 'Pilih kategori',
                          icon: Icons.sell_outlined,
                        ),
                        items: TaskCategory.values
                            .map((category) => DropdownMenuItem(
                                  value: category,
                                  child: Text(category.label),
                                ))
                            .toList(),
                        onChanged: (value) {
                          if (value != null) setState(() => _category = value);
                        },
                      ),
                      const SizedBox(height: 19),
                      const _FieldLabel('Tenggat'),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: _selectDate,
                        borderRadius: BorderRadius.circular(11),
                        child: InputDecorator(
                          decoration: _inputDecoration(
                            hint: 'Pilih tanggal',
                            icon: Icons.calendar_month_outlined,
                          ),
                          child: Text(date,
                              style: const TextStyle(color: _ink, fontSize: 14)),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () => context.go('/'),
                            child: const Text('Batal'),
                          ),
                          const SizedBox(width: 10),
                          FilledButton.icon(
                            onPressed: _saveTask,
                            icon: const Icon(Icons.check_rounded, size: 18),
                            label: const Text('Simpan tugas'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: _ink,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

InputDecoration _inputDecoration({required String hint, required IconData icon}) {
  return InputDecoration(
    hintText: hint,
    prefixIcon: Icon(icon, size: 19, color: _muted),
    filled: true,
    fillColor: const Color(0xFFFCFCFE),
    contentPadding: const EdgeInsets.symmetric(horizontal: 13, vertical: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(11),
      borderSide: const BorderSide(color: _line),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(11),
      borderSide: const BorderSide(color: _line),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(11),
      borderSide: const BorderSide(color: _violet, width: 1.4),
    ),
  );
}

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<TaskStore>();
    final total = store.tasks.length;
    final completed = store.completedCount;
    final progress = total == 0 ? 0.0 : completed / total;
    final width = MediaQuery.sizeOf(context).width;
    final horizontal = width < 600 ? 20.0 : 42.0;
    final categoryCounts = {
      for (final category in TaskCategory.values)
        category: store.tasks.where((task) => task.category == category).length,
    };

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(horizontal, 30, horizontal, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PageHeading(
            eyebrow: 'Lihat progresmu',
            title: 'Statistik',
            subtitle: 'Pantau perkembangan tugas kuliahmu.',
          ),
          const SizedBox(height: 26),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth < 580 ? 1 : 3;
              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [
                  _SummaryCard(
                    width: _cardWidth(constraints.maxWidth, columns),
                    icon: Icons.assignment_outlined,
                    label: 'Total tugas',
                    value: '$total',
                    tint: const Color(0xFFEDEAFF),
                    iconColor: _violet,
                  ),
                  _SummaryCard(
                    width: _cardWidth(constraints.maxWidth, columns),
                    icon: Icons.pending_actions_rounded,
                    label: 'Dalam proses',
                    value: '${store.pendingCount}',
                    tint: const Color(0xFFFFF1DF),
                    iconColor: const Color(0xFFE69A3A),
                  ),
                  _SummaryCard(
                    width: _cardWidth(constraints.maxWidth, columns),
                    icon: Icons.task_alt_rounded,
                    label: 'Selesai',
                    value: '$completed',
                    tint: const Color(0xFFE2F5EF),
                    iconColor: const Color(0xFF36A884),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final stacked = constraints.maxWidth < 740;
              final progressCard = _ProgressCard(
                progress: progress,
                completed: completed,
                total: total,
              );
              final categoryCard = _CategoryBreakdown(
                counts: categoryCounts,
                total: total,
              );
              if (stacked) {
                return Column(
                  children: [
                    progressCard,
                    const SizedBox(height: 14),
                    categoryCard,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: progressCard),
                  const SizedBox(width: 14),
                  Expanded(child: categoryCard),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({
    required this.progress,
    required this.completed,
    required this.total,
  });

  final double progress;
  final int completed;
  final int total;

  @override
  Widget build(BuildContext context) {
    return _StatPanel(
      title: 'Progres keseluruhan',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${(progress * 100).round()}%',
                style: const TextStyle(
                  color: _ink,
                  fontSize: 36,
                  height: 1,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 9),
              Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Text(
                  '$completed dari $total tugas selesai',
                  style: const TextStyle(color: _muted, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 9,
              backgroundColor: const Color(0xFFF0EFF6),
              color: _violet,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            total == 0
                ? 'Tambahkan tugas untuk mulai melihat progres.'
                : (progress == 1
                    ? 'Hebat! Semua tugasmu sudah selesai.'
                    : 'Terus lanjutkan, kamu sudah di jalur yang tepat.'),
            style: const TextStyle(color: _muted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _CategoryBreakdown extends StatelessWidget {
  const _CategoryBreakdown({required this.counts, required this.total});

  final Map<TaskCategory, int> counts;
  final int total;

  @override
  Widget build(BuildContext context) {
    const colors = {
      TaskCategory.kuliah: _violet,
      TaskCategory.proyek: Color(0xFF268D82),
      TaskCategory.pribadi: Color(0xFFE2953D),
    };
    return _StatPanel(
      title: 'Tugas per kategori',
      child: Column(
        children: TaskCategory.values.map((category) {
          final count = counts[category] ?? 0;
          final ratio = total == 0 ? 0.0 : count / total;
          final color = colors[category]!;
          return Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: 9),
                SizedBox(
                  width: 58,
                  child: Text(category.label,
                      style: const TextStyle(color: _muted, fontSize: 12)),
                ),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: ratio,
                      minHeight: 7,
                      backgroundColor: const Color(0xFFF0EFF6),
                      color: color,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: 18,
                  child: Text(
                    '$count',
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      color: _ink,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _StatPanel extends StatelessWidget {
  const _StatPanel({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _line),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(
            color: _ink, fontSize: 14, fontWeight: FontWeight.w700,
          )),
          child,
        ],
      ),
    );
  }
}

double _cardWidth(double availableWidth, int columns) {
  if (columns == 1) return availableWidth;
  return (availableWidth - (14 * (columns - 1))) / columns;
}

String _todayLabel(BuildContext context) {
  final locale = MaterialLocalizations.of(context);
  return locale.formatFullDate(DateTime.now());
}
