import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubjectDetailsController extends GetxController {
  // 🔥 بيانات المادة
  final String subject;
  final String teacher;
  final IconData icon;
  final Color color;

  SubjectDetailsController({
    required this.subject,
    required this.teacher,
    required this.icon,
    required this.color,
  });

  // 🔥 final grade
  var finalGrade = 92.obs;

  // 🔥 assignments
  final assignments = [
    {"title": "Homework 1", "grade": "10 / 10"},
    {"title": "Homework 2", "grade": "8 / 10"},
    {"title": "Project", "grade": "18 / 20"},
  ].obs;

  // 🔥 exams
  final exams = [
    {"title": "Quiz 1", "grade": "15 / 20"},
    {"title": "Midterm", "grade": "40 / 50"},
    {"title": "Final Exam", "grade": "37 / 40"},
  ].obs;

  // 🔥 teacher notes
  var teacherNote =
      "Excellent classroom participation and consistent homework submission."
          .obs;
}
