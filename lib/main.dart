import 'package:exam_schedule/screens/exam_details.dart';
import 'package:exam_schedule/screens/exam_list.dart';
import 'package:flutter/material.dart';

import 'models/exam.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.red.shade300),
      ),
      initialRoute: "/",
      routes: {
        "/" : (context) => const ExamListScreen(),
        "/details" : (context) {
          final exam = ModalRoute.of(context)!.settings.arguments as Exam;
          return ExamDetailScreen(exam: exam);
        }
      },
    );
  }
}

