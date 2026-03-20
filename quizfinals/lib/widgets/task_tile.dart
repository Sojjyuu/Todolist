import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskTile extends StatefulWidget {
  final Task task;
  final Color accentColor;
  final VoidCallback onToggle;
  final void Function(String title, String description) onEdit;
  final VoidCallback onDelete;

  const TaskTile({
    super.key,
    required this.task,
    required this.accentColor,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<TaskTile> createState() => _TaskTileState();
}

class _TaskTileState extends State<TaskTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    )..forward();
    _fadeAnim =
        CurvedAnimation(parent: _animController, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _openEditDialog(BuildContext context) {
    final titleCtrl =
        TextEditingController(text: widget.task.title);
    final descCtrl =
        TextEditingController(text: widget.task.description);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'แก้ไขงาน',
          style: TextStyle(
            color: Color(0xFF1565C0),
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              autofocus: true,
              maxLength: 200,
              style: const TextStyle(
                color: Color(0xFF1565C0),
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                labelText: 'ชื่องาน',
                labelStyle: const TextStyle(color: Color(0xFF90CAF9)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFFBBDEFB)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide:
                      const BorderSide(color: Color(0xFF1E88E5), width: 2),
                ),
                counterStyle:
                    const TextStyle(color: Color(0xFF90CAF9), fontSize: 11),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descCtrl,
              maxLines: 4,
              maxLength: 500,
              style: const TextStyle(
                  color: Color(0xFF1E88E5), fontSize: 13.5),
              decoration: InputDecoration(
                labelText: 'รายละเอียด (ไม่บังคับ)',
                labelStyle: const TextStyle(color: Color(0xFF90CAF9)),
                alignLabelWithHint: true,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFFBBDEFB)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide:
                      const BorderSide(color: Color(0xFF1E88E5), width: 2),
                ),
                counterStyle:
                    const TextStyle(color: Color(0xFF90CAF9), fontSize: 11),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF90CAF9)),
            child: const Text('ยกเลิก'),
          ),
          ElevatedButton(
            onPressed: () {
              final t = titleCtrl.text.trim();
              if (t.isEmpty) return;
              widget.onEdit(t, descCtrl.text.trim());
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E88E5),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('บันทึก'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'ลบงานนี้?',
          style: TextStyle(
              color: Color(0xFF1565C0), fontWeight: FontWeight.w700),
        ),
        content: Text(
          '"${widget.task.title}"',
          style: const TextStyle(color: Color(0xFF64B5F6)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF90CAF9)),
            child: const Text('ยกเลิก'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF5350),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              Navigator.pop(context);
              widget.onDelete();
            },
            child: const Text('ลบ'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasDesc = widget.task.description.isNotEmpty;

    return FadeTransition(
      opacity: _fadeAnim,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: widget.task.isDone
                ? const Color(0xFFE3F2FD)
                : const Color(0xFFBBDEFB),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: widget.accentColor.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            // Main row
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: hasDesc
                  ? () => setState(() {})
                  : null, // tap to expand desc
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Checkbox
                    GestureDetector(
                      onTap: widget.onToggle,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(top: 1),
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: widget.task.isDone
                              ? const Color(0xFF1E88E5)
                              : Colors.white,
                          border: Border.all(
                            color: widget.task.isDone
                                ? const Color(0xFF1E88E5)
                                : const Color(0xFFBBDEFB),
                            width: 2,
                          ),
                        ),
                        child: widget.task.isDone
                            ? const Icon(Icons.check_rounded,
                                size: 13, color: Colors.white)
                            : null,
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Title + description preview
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.task.title,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: widget.task.isDone
                                  ? const Color(0xFFB0BEC5)
                                  : const Color(0xFF1565C0),
                              decoration: widget.task.isDone
                                  ? TextDecoration.lineThrough
                                  : null,
                              decorationColor: const Color(0xFF90CAF9),
                            ),
                          ),
                          if (hasDesc) ...[
                            const SizedBox(height: 3),
                            Text(
                              widget.task.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12.5,
                                color: widget.task.isDone
                                    ? const Color(0xFFCFD8DC)
                                    : const Color(0xFF64B5F6),
                                height: 1.4,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    // Actions
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (!widget.task.isDone)
                          IconButton(
                            icon: const Icon(Icons.edit_outlined, size: 18),
                            color: const Color(0xFF90CAF9),
                            tooltip: 'แก้ไข',
                            constraints: const BoxConstraints(
                                minWidth: 32, minHeight: 32),
                            padding: EdgeInsets.zero,
                            onPressed: () => _openEditDialog(context),
                          ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, size: 18),
                          color: const Color(0xFF90CAF9),
                          tooltip: 'ลบ',
                          constraints:
                              const BoxConstraints(minWidth: 32, minHeight: 32),
                          padding: EdgeInsets.zero,
                          onPressed: () => _confirmDelete(context),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
