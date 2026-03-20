import 'package:flutter/material.dart';
import '../models/task.dart';
import 'task_tile.dart';

class TaskSection extends StatelessWidget {
  final String title;
  final List<Task> tasks;
  final String emptyMessage;
  final Color accentColor;
  final void Function(String) onToggle;
  final void Function(String, String, String) onEdit;
  final void Function(String) onDelete;

  const TaskSection({
    super.key,
    required this.title,
    required this.tasks,
    required this.emptyMessage,
    required this.accentColor,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title.toUpperCase(),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: accentColor.withOpacity(0.6),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  height: 1,
                  color: accentColor.withOpacity(0.15),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  '${tasks.length}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: accentColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (tasks.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Text(
                  emptyMessage,
                  style: TextStyle(
                    color: accentColor.withOpacity(0.4),
                    fontSize: 14,
                  ),
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: tasks.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, i) => TaskTile(
                key: ValueKey(tasks[i].id),
                task: tasks[i],
                accentColor: accentColor,
                onToggle: () => onToggle(tasks[i].id),
                onEdit: (title, desc) => onEdit(tasks[i].id, title, desc),
                onDelete: () => onDelete(tasks[i].id),
              ),
            ),
        ],
      ),
    );
  }
}
