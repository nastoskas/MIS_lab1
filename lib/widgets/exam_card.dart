import 'package:exam_schedule/models/exam.dart';
import 'package:flutter/material.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final Color cardColor = isPast ? Colors.grey.shade300 : Colors.green.shade100;
    final Color accentColor = isPast ? Colors.grey.shade600 : Colors.green.shade700;
    return GestureDetector(
        onTap: (){
          Navigator.pushNamed(context, "/details", arguments: exam);
        },
        child: Card(
          color: cardColor,
          elevation: 2,
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: accentColor),
          ),
          child: Padding(
            padding: EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.menu_book, color: accentColor, ),
                    SizedBox(width: 8,),
                    Expanded(child: Text(
                      exam.subjectName,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: accentColor,
                        decoration: isPast ? TextDecoration.lineThrough : null
                        ),
                      )
                    ),
                    Icon(
                      isPast ? Icons.check_circle : Icons.pending_actions,
                      color: accentColor,
                    )
                  ],
                ),
                SizedBox(height: 10,),
                Row(
                  children: [
                    Icon(Icons.calendar_today, size: 18,),
                    SizedBox(width: 6,),
                    Text("${exam.dateTime.day.toString().padLeft(2, '0')}."
                        "${exam.dateTime.month.toString().padLeft(2, '0')}."
                        "${exam.dateTime.year}"),
                    SizedBox(width: 16,),
                    Icon(Icons.access_time, size: 18),
                    SizedBox(width: 6,),
                    Text("${exam.dateTime.hour.toString().padLeft(2, '0')}:"
                        "${exam.dateTime.minute.toString().padLeft(2, '0')}")
                  ],
                ),
                SizedBox(height: 6,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.location_on, size: 18,),
                    SizedBox(width: 6,),
                    Expanded(child: Text(exam.rooms.join(', ')))
                  ],
                )
              ],
            ),
          ),
        )
    );
  }
}
