import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../screens/grades/subject_details_screen.dart';

class GradesController extends GetxController {
  // 🔥 subjects list
  final grades = [
    {
      "subject": "Mathematics",
      "teacher": "Mr. John",
      "grade": "92",
      "color": Colors.blue,
      "icon": Icons.calculate,
    },
    {
      "subject": "Arabic",
      "teacher": "Mrs. Sarah",
      "grade": "88",
      "color": Colors.purple,
      "icon": Icons.menu_book,
    },
    {
      "subject": "English",
      "teacher": "Mr. David",
      "grade": "95",
      "color": Colors.teal,
      "icon": Icons.language,
    },
    {
      "subject": "Science",
      "teacher": "Dr. Alex",
      "grade": "90",
      "color": Colors.orange,
      "icon": Icons.science,
    },
    {
      "subject": "History",
      "teacher": "Mr. Michael",
      "grade": "85",
      "color": Colors.pink,
      "icon": Icons.history_edu,
    },
  ].obs;

  // 🔥 open details
  void openSubjectDetails({
    required String subject,
    required String teacher,
    required IconData icon,
    required Color color,
  }) {
    Get.to(
      () => SubjectDetailsScreen(
        subject: subject,
        teacher: teacher,
        icon: icon,
        color: color,
      ),
    );
  }
}
