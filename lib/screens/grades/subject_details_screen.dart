import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/subject_details_controller.dart';

class SubjectDetailsScreen extends StatelessWidget {
  final String subject;
  final String teacher;
  final IconData icon;
  final Color color;

  const SubjectDetailsScreen({
    super.key,
    required this.subject,
    required this.teacher,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final SubjectDetailsController controller = Get.put(
      SubjectDetailsController(
        subject: subject,
        teacher: teacher,
        icon: icon,
        color: color,
      ),
    );

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF070B1D), Color(0xFF1E3A8A), Color(0xFF2563EB)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),

                const SizedBox(height: 10),

                // 🔥 HEADER
                ClipRRect(
                  borderRadius: BorderRadius.circular(28),

                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(25),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.15),
                        ),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Icon(
                            controller.icon,
                            color: controller.color,
                            size: 55,
                          ),

                          const SizedBox(height: 15),

                          Text(
                            controller.subject,
                            style: const TextStyle(
                              fontSize: 30,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "Teacher: ${controller.teacher}",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // 🔥 FINAL GRADE
                sectionTitle("Final Grade"),

                const SizedBox(height: 12),

                glassCard(
                  child: Obx(() {
                    return Column(
                      children: [
                        Text(
                          "${controller.finalGrade.value}%",
                          style: TextStyle(
                            color: controller.color,
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),

                          child: LinearProgressIndicator(
                            value: controller.finalGrade.value / 100,
                            minHeight: 10,
                            backgroundColor: Colors.white24,
                            color: controller.color,
                          ),
                        ),
                      ],
                    );
                  }),
                ),

                const SizedBox(height: 25),

                // 🔥 ASSIGNMENTS
                sectionTitle("Assignments"),

                const SizedBox(height: 12),

                Obx(() {
                  return Column(
                    children: controller.assignments
                        .map(
                          (item) => assignmentCard(
                            item["title"].toString(),
                            item["grade"].toString(),
                          ),
                        )
                        .toList(),
                  );
                }),

                const SizedBox(height: 25),

                // 🔥 EXAMS
                sectionTitle("Exams"),

                const SizedBox(height: 12),

                Obx(() {
                  return Column(
                    children: controller.exams
                        .map(
                          (item) => assignmentCard(
                            item["title"].toString(),
                            item["grade"].toString(),
                          ),
                        )
                        .toList(),
                  );
                }),

                const SizedBox(height: 25),

                // 🔥 NOTES
                sectionTitle("Teacher Notes"),

                const SizedBox(height: 12),

                glassCard(
                  child: Obx(() {
                    return Text(
                      controller.teacherNote.value,
                      style: const TextStyle(color: Colors.white, height: 1.5),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),

      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withOpacity(0.15)),
          ),

          child: child,
        ),
      ),
    );
  }

  Widget assignmentCard(String title, String grade) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),

      child: glassCard(
        child: Row(
          children: [
            const Icon(Icons.assignment, color: Colors.white),

            const SizedBox(width: 15),

            Expanded(
              child: Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),

            Text(
              grade,
              style: const TextStyle(
                color: Colors.greenAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
