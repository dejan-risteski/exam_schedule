import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  String _remainingTime() {
    final diff = exam.dateTime.difference(DateTime.now());
    if (diff.isNegative) return 'Испитот е веќе одржан';
    final days = diff.inDays;
    final hours = diff.inHours % 24;
    return '$days дена, $hours часа';
  }

  Widget _row(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.indigo),
      title: Text(
        label,
        style: const TextStyle(fontSize: 13, color: Colors.grey),
      ),
      subtitle: Text(value, style: const TextStyle(fontSize: 18)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subject),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _row(Icons.book, 'Предмет', exam.subject),
              _row(Icons.calendar_today, 'Датум', exam.formattedDate),
              _row(Icons.access_time, 'Време', exam.formattedTime),
              _row(Icons.location_on, 'Простории', exam.rooms.join(', ')),
              const Divider(),
              _row(
                Icons.hourglass_bottom,
                'Преостанато време',
                _remainingTime(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
