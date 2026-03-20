import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/add_task_bar.dart';
import '../widgets/task_section.dart';
import '../widgets/stats_row.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<TaskProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFF1E88E5)),
              );
            }
            return CustomScrollView(
              slivers: [
                // App bar
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 110,
                  backgroundColor: const Color(0xFFF0F7FF),
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
                    title: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          margin: const EdgeInsets.only(right: 8, bottom: 1),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E88E5),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                        const Text(
                          'TaskFlow',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1565C0),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Stats
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                    child: StatsRow(
                      pending: provider.pendingTasks.length,
                      done: provider.doneTasks.length,
                    ),
                  ),
                ),

                // Add task input
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                    child: AddTaskBar(
                      onAdd: (title, desc) => provider.addTask(title, description: desc),
                    ),
                  ),
                ),

                // Pending section
                SliverToBoxAdapter(
                  child: TaskSection(
                    title: 'งานที่ยังค้างอยู่',
                    tasks: provider.pendingTasks,
                    emptyMessage: 'ไม่มีงานค้างอยู่ 🎉',
                    accentColor: const Color(0xFF1E88E5),
                    onToggle: provider.toggleTask,
                    onEdit: (id, title, desc) =>
                        provider.editTask(id, title, description: desc),
                    onDelete: provider.deleteTask,
                  ),
                ),

                // Done section
                SliverToBoxAdapter(
                  child: TaskSection(
                    title: 'งานที่เสร็จแล้ว',
                    tasks: provider.doneTasks,
                    emptyMessage: 'ยังไม่มีงานที่เสร็จ 💪',
                    accentColor: const Color(0xFF42A5F5),
                    onToggle: provider.toggleTask,
                    onEdit: (id, title, desc) =>
                        provider.editTask(id, title, description: desc),
                    onDelete: provider.deleteTask,
                  ),
                ),

                const SliverPadding(padding: EdgeInsets.only(bottom: 32)),
              ],
            );
          },
        ),
      ),
    );
  }
}
