import 'package:flutter/material.dart';

class StatsRow extends StatelessWidget {
  final int pending;
  final int done;

  const StatsRow({super.key, required this.pending, required this.done});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatChip(
          count: pending,
          label: 'งานค้างอยู่',
          color: const Color(0xFF1E88E5),
          bgColor: const Color(0xFFE3F2FD),
        ),
        const SizedBox(width: 10),
        _StatChip(
          count: done,
          label: 'เสร็จแล้ว',
          color: const Color(0xFF0288D1),
          bgColor: const Color(0xFFE1F5FE),
        ),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final int count;
  final String label;
  final Color color;
  final Color bgColor;

  const _StatChip({
    required this.count,
    required this.label,
    required this.color,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$count',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(color: color.withOpacity(0.8), fontSize: 13),
          ),
        ],
      ),
    );
  }
}
