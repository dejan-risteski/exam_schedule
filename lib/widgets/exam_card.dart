import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = exam.isPast ? Colors.grey.shade300 : Colors.green.shade100;
    final iconColor = exam.isPast
        ? Colors.grey.shade700
        : Colors.green.shade800;

    return Card(
      color: color,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 3,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subject,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 18, color: iconColor),
                  const SizedBox(width: 6),
                  Text(exam.formattedDate),
                  const SizedBox(width: 16),
                  Icon(Icons.access_time, size: 18, color: iconColor),
                  const SizedBox(width: 6),
                  Text(exam.formattedTime),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.location_on, size: 18, color: iconColor),
                  const SizedBox(width: 6),
                  Expanded(child: Text(exam.rooms.join(', '))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
