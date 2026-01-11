import 'package:flutter/material.dart';
import 'package:untitled4/utils/MyColors.dart';
import 'package:untitled4/utils/myImages.dart';
import 'package:untitled4/utils/MyTexts.dart';
import 'package:untitled4/utils/userTempData.dart';
import 'package:untitled4/views/login/loginView.dart';
import 'package:untitled4/utils/sessionStorage.dart';

//sharedComponents
import 'package:untitled4/views/sharedComponents/bottomMenu.dart';
import 'package:untitled4/views/sharedComponents/topIconButton.dart';
import 'package:untitled4/views/home/elements/taskTitle.dart';
import 'package:untitled4/views/home/elements/chipPill.dart';
import 'package:untitled4/views/sharedComponents/taskWidget.dart';

import '../../models/task.dart';
import '../../utils/db_service.dart';

enum CardAction { view, edit, delete }

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  List<Task> _tasks = [];
  bool _loadingTasks = true;
  String _userName = '';

  int _activeTasksCount  = 0;
  int _closedTasksCount  = 0;
  int _allTasksCount  = 0;

  bool _loadingCounts = true;

  @override
  void initState() {
    super.initState();
    _init();
  }

  int _currentIndex = 0;

  Future<bool> _confirmDelete(BuildContext context, {required String title}) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Delete task?'),
          content: Text('Are you sure you want to delete "$title"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                elevation: 0,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  Future<void> _init() async {
    await _loadUser();
    await _seedDemoTasksIfEmpty();
    await _loadTasks();
    await _loadChipPillInfo();
  }

  Future<void> _editTaskDialog(BuildContext context, Task task) async {
    final titleCtrl = TextEditingController(text: task.title);
    final subtitleCtrl = TextEditingController(text: task.subtitle);

    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Edit task'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Title'),
                  validator: (v) {
                    final s = (v ?? '').trim();
                    if (s.isEmpty) return 'Title is required';
                    if (s.length < 3) return 'Min 3 chars';
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: subtitleCtrl,
                  decoration: const InputDecoration(labelText: 'Subtitle'),
                  validator: (v) {
                    final s = (v ?? '').trim();
                    if (s.isEmpty) return 'Subtitle is required';
                    return null;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (!(formKey.currentState?.validate() ?? false)) return;
                Navigator.of(ctx).pop(true);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    if (saved != true) return;

    final updated = Task(
      id: task.id,
      title: titleCtrl.text.trim(),
      subtitle: subtitleCtrl.text.trim(),
      iconCode: task.iconCode,
      accentColor: task.accentColor,
      finished: task.finished,
    );

    await DbService.updateTask(updated);
    await _loadTasks();
    await _loadChipPillInfo();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Task updated')),
    );
  }

  Future<void> _showTaskDetails(BuildContext context, Task task) async {
    final fresh = await DbService.getTaskById(task.id!);
    final t = fresh ?? task;

    if (!mounted) return;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(22),
              topRight: Radius.circular(22),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 18,
                offset: const Offset(0, -6),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Color(t.accentColor),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        IconData(t.iconCode, fontFamily: 'MaterialIcons'),
                        color: MyColors.primaryText,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        t.title,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          color: MyColors.primaryText,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  t.subtitle,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                    color: Colors.black.withOpacity(0.65),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text(
                      'Status:',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: MyColors.primaryText,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      t.finished == 1 ? 'Finished' : 'Active',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: t.finished == 1 ? Colors.green : Colors.orange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _seedDemoTasksIfEmpty() async {
    final tasks = await DbService.getTasks();
    if (tasks.isNotEmpty) return;

    await DbService.insertTask(Task(
      title: 'Next event',
      subtitle: 'No upcoming events yet',
      iconCode: Icons.schedule.codePoint,
      accentColor: 0xFFEFF4FF,
    ));

    await DbService.insertTask(Task(
      title: 'Daily reward',
      subtitle: 'Collect your bonus points',
      iconCode: Icons.star_border.codePoint,
      accentColor: 0xFFFFF0F6,
    ));
  }

  Future<void> _loadTasks() async {
    final tasks = await DbService.getTasks();
    if (!mounted) return;
    setState(() {
      _tasks = tasks;
      _loadingTasks = false;
    });
  }

  Future<void> _loadChipPillInfo() async {
    final active = await DbService.getActiveTasksCount();
    final all = await DbService.getAllTasksCount();
    final closed = await DbService.getClosedTasksCount();

    if (!mounted) return;
    setState(() {
      _activeTasksCount = active;
      _allTasksCount = all;
      _closedTasksCount = closed;
      _loadingCounts = false;
    });
}

  Future<void> _loadUser() async {
    final name = await SessionService.getUserName();
    if (!mounted) return;
    setState(() => _userName = name ?? 'User');
  }

  void _onNavTap(int index) => setState(() => _currentIndex = index);

  void _logout(BuildContext context) async {
    await SessionService.logout();

    FocusManager.instance.primaryFocus?.unfocus();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const LoginView(),
        transitionDuration: const Duration(milliseconds: 320),
        reverseTransitionDuration: const Duration(milliseconds: 260),
        transitionsBuilder: (_, animation, __, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
            reverseCurve: Curves.easeInCubic,
          );

          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.08, 0),
              end: Offset.zero,
            ).animate(curved),
            child: FadeTransition(
              opacity: Tween<double>(begin: 0.0, end: 1.0).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,

        bottomNavigationBar: BottomMenu(
          currentIndex: _currentIndex,
          onTap: _onNavTap,
        ),

        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 0),
              child: Row(
                children: [
                  Image.asset(MyImages.logo, width: 40, height: 40),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Dashboard',
                      style: TextStyle(
                        color: MyColors.primaryText,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        height: 1.0,
                      ),
                    ),
                  ),
                  TopIconButton(icon: Icons.search, onTap: () {}),
                  const SizedBox(width: 10),
                  TopIconButton(icon: Icons.notifications_none, onTap: () {}, showDot: true),
                  const SizedBox(width: 10),
                  TopIconButton(icon: Icons.logout, onTap: () => _logout(context)),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF471AA0), Color(0xFFBB84E8)],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.12),
                              blurRadius: 18,
                              offset: const Offset(0, 12),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 54,
                              height: 54,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.25),
                                  width: 1,
                                ),
                              ),
                              child: const Icon(Icons.person_outline, color: Colors.white, size: 30),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${MyTexts.greeting}, $_userName',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      fontSize: 18,
                                      height: 1.0,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    MyTexts.homeSubtitles,
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.9),
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w400,
                                      fontSize: 13,
                                      height: 1.2,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: [
                                      ChipPill(
                                        icon: Icons.bolt,
                                        label: _loadingCounts ? 'Active: ...' : 'Active: $_activeTasksCount',
                                        color: Colors.white.withValues(alpha: 0.18),
                                      ),
                                      ChipPill(
                                        icon: Icons.emoji_events,
                                        label: _loadingCounts ? 'Closed: ...' : 'Closed: $_closedTasksCount',
                                        color: Colors.white.withValues(alpha: 0.18),
                                      ),
                                      ChipPill(
                                        icon: Icons.local_fire_department_outlined,
                                        label: _loadingCounts ? 'All: ...' : 'All: $_allTasksCount',
                                        color: Colors.white.withValues(alpha: 0.18),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 22),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            MyTexts.quickActions,
                            style: TextStyle(
                              color: MyColors.primaryText,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              height: 1.0,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              MyTexts.seeAll,
                              style: TextStyle(
                                color: MyColors.primaryText,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Wrap(
                        spacing: 14,
                        runSpacing: 14,
                        children: const [
                          TaskTitle(icon: Icons.check, label: MyTexts.action, accent: Color(0xFFF7F2FF)),
                          TaskTitle(icon: Icons.place_outlined, label: MyTexts.goThere, accent: Color(0xFFFFF4E9)),
                          TaskTitle(icon: Icons.repeat, label: MyTexts.routine, accent: Color(0xFFEFFAF3)),
                          TaskTitle(icon: Icons.emoji_events_outlined, label: MyTexts.goal, accent: Color(0xFFEFF4FF)),
                        ],
                      ),

                      const SizedBox(height: 24),

                      const Text(
                        MyTexts.tasks,
                        style: TextStyle(
                          color: MyColors.primaryText,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(height: 10),

                      if (_loadingTasks)
                        const Center(child: Padding(
                          padding: EdgeInsets.only(top: 30),
                          child: CircularProgressIndicator(),
                        ))
                      else
                        Column(
                          children: _tasks.map((t) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: TaskWidget(
                                icon: IconData(t.iconCode, fontFamily: 'MaterialIcons'),
                                title: t.title,
                                subtitle: t.subtitle,
                                accent: Color(t.accentColor),
                                finished: t.finished == 1,
                                onToggleFinished: () async {
                                  await DbService.setFinished(id: t.id!, finished: t.finished == 0);
                                  await _loadTasks();
                                  await _loadChipPillInfo();
                                },
                                onTap: () async {
                                  final fresh = await DbService.getTaskById(t.id!);
                                  if (fresh == null) return;
                                  if (!mounted) return;
                                  await _showTaskDetails(context, fresh);
                                },
                                onView: () async {
                                  final fresh = await DbService.getTaskById(t.id!);
                                  if (fresh == null) return;
                                  if (!mounted) return;
                                  await _showTaskDetails(context, fresh);
                                },
                                onEdit: () async {
                                  final fresh = await DbService.getTaskById(t.id!);
                                  if (fresh == null) return;
                                  if (!mounted) return;
                                  await _editTaskDialog(context, fresh);
                                },
                                onDelete: () async {
                                  final ok = await _confirmDelete(context, title: t.title);
                                  if (!ok) return;

                                  await DbService.deleteTask(t.id!);
                                  await _loadTasks();
                                  await _loadChipPillInfo();


                                  if (!mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Task deleted')),
                                  );
                                },
                              ),
                            );
                          }).toList(),
                        )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}