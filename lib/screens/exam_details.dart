import 'package:exam_schedule/models/exam.dart';
import 'package:flutter/material.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;
  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final Color accentColor = isPast ? Colors.grey.shade600 : Colors.green.shade700;
    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subjectName),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Card(
          color: isPast ? Colors.grey.shade300 : Colors.green.shade100,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: accentColor),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(
                    isPast ? Icons.check_circle : Icons.hourglass_bottom,
                    size: 40,
                    color: accentColor,
                  ),
                  SizedBox(height: 10),
                  Text(
                    isPast ? 'Испитот е поминат' : 'Преостанато време',
                    style: TextStyle(fontSize: 16, color: accentColor),
                  ),
                  SizedBox(height: 6,),
                  if(!isPast)
                    Text("${exam.timeRemaining.inDays} дена, ${exam.timeRemaining.inHours % 24} часа",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: accentColor),
                    )
                ],
              ),
            ),
          ),
          SizedBox(height: 16,),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.menu_book),
                    title: const Text('Предмет'),
                    subtitle: Text(exam.subjectName),
                  ),
                  ListTile(
                    leading: const Icon(Icons.calendar_today),
                    title: const Text('Датум'),
                    subtitle: Text("${exam.dateTime.day.toString().padLeft(2, '0')}."
                        "${exam.dateTime.month.toString().padLeft(2, '0')}."
                        "${exam.dateTime.year}"),
                  ),
                  ListTile(
                    leading: const Icon(Icons.access_time),
                    title: const Text('Време'),
                    subtitle: Text("${exam.dateTime.hour.toString().padLeft(2, '0')}:"
                        "${exam.dateTime.minute.toString().padLeft(2, '0')}"),
                  ),
                  ListTile(
                    leading: const Icon(Icons.location_on),
                    title: const Text('Простории'),
                    subtitle: Text(exam.rooms.join(', ')),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
