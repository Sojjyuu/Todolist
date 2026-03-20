import 'package:flutter/material.dart';

class AddTaskBar extends StatefulWidget {
  final void Function(String title, String description) onAdd;

  const AddTaskBar({super.key, required this.onAdd});

  @override
  State<AddTaskBar> createState() => _AddTaskBarState();
}

class _AddTaskBarState extends State<AddTaskBar> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  bool _expanded = false;

  void _submit() {
    final title = _titleCtrl.text.trim();
    if (title.isEmpty) return;
    widget.onAdd(title, _descCtrl.text.trim());
    _titleCtrl.clear();
    _descCtrl.clear();
    setState(() => _expanded = false);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _expanded
              ? const Color(0xFF1E88E5)
              : const Color(0xFFBBDEFB),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E88E5).withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Title row
          Row(
            children: [
              const SizedBox(width: 14),
              const Icon(Icons.add_circle_outline, color: Color(0xFF90CAF9), size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _titleCtrl,
                  onTap: () => setState(() => _expanded = true),
                  onSubmitted: (_) => _expanded ? null : _submit(),
                  maxLength: 200,
                  style: const TextStyle(
                    color: Color(0xFF1565C0),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: const InputDecoration(
                    hintText: 'เพิ่มงานใหม่...',
                    hintStyle: TextStyle(color: Color(0xFF90CAF9)),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                    counterText: '',
                  ),
                ),
              ),
              if (!_expanded)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: SizedBox(
                    width: 36,
                    height: 36,
                    child: ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E88E5),
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 0,
                      ),
                      child: const Icon(Icons.add, color: Colors.white, size: 20),
                    ),
                  ),
                ),
            ],
          ),

          // Description field (expanded)
          if (_expanded) ...[
            const Divider(height: 1, color: Color(0xFFE3F2FD)),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
              child: TextField(
                controller: _descCtrl,
                maxLines: 3,
                minLines: 2,
                maxLength: 500,
                style: const TextStyle(
                  color: Color(0xFF1E88E5),
                  fontSize: 13.5,
                ),
                decoration: const InputDecoration(
                  hintText: 'รายละเอียดงาน (ไม่บังคับ)...',
                  hintStyle: TextStyle(color: Color(0xFFB3D4F5), fontSize: 13.5),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 10),
                  counterStyle: TextStyle(color: Color(0xFF90CAF9), fontSize: 11),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      _titleCtrl.clear();
                      _descCtrl.clear();
                      setState(() => _expanded = false);
                      FocusScope.of(context).unfocus();
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF90CAF9),
                    ),
                    child: const Text('ยกเลิก'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: _submit,
                    icon: const Icon(Icons.add, size: 16),
                    label: const Text('เพิ่มงาน'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E88E5),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
