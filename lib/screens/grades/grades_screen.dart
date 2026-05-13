import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../controllers/grades_controller.dart';
import '../../core/theme/theme_provider.dart';

class GradesScreen extends StatelessWidget {
  GradesScreen({super.key});

  final GradesController controller = Get.put(GradesController());

  @override
  Widget build(BuildContext context) {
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
          child: Column(
            children: [
              // 🌍 language
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () {
                      if (context.locale.languageCode == 'en') {
                        context.setLocale(const Locale('ar'));
                      } else {
                        context.setLocale(const Locale('en'));
                      }
                    },
                    icon: const Icon(Icons.language, color: Colors.white),
                  ),
                ],
              ),

              // 🌙 theme
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () {
                      var themeProvider = Provider.of<ThemeProvider>(
                        context,
                        listen: false,
                      );

                      themeProvider.toggleTheme();
                    },
                    icon: const Icon(Icons.dark_mode, color: Colors.white),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Text(
                StringTranslateExtension("grades").tr(),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                "Student Performance Summary",
                style: TextStyle(color: Colors.white70),
              ),

              const SizedBox(height: 25),

              // 🔥 REACTIVE LIST
              Expanded(
                child: Obx(() {
                  return ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: controller.grades.length,

                    itemBuilder: (context, index) {
                      final item = controller.grades[index];

                      return GradeCard(
                        subject: item["subject"] as String,
                        teacher: item["teacher"] as String,
                        grade: item["grade"] as String,
                        color: item["color"] as Color,
                        icon: item["icon"] as IconData,
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class GradeCard extends StatelessWidget {
  final String subject;
  final String teacher;
  final String grade;
  final Color color;
  final IconData icon;

  const GradeCard({
    super.key,
    required this.subject,
    required this.teacher,
    required this.grade,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final GradesController controller = Get.find<GradesController>();

    return GestureDetector(
      onTap: () {
        controller.openSubjectDetails(
          subject: subject,
          teacher: teacher,
          icon: icon,
          color: color,
        );
      },

      child: Padding(
        padding: const EdgeInsets.only(bottom: 15),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),

          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),

            child: Container(
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withOpacity(0.15)),
              ),

              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,

                    decoration: BoxDecoration(
                      color: color.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: color),
                    ),

                    child: Icon(icon, color: Colors.white),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          subject,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          teacher,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),

                  Text(
                    "$grade%",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
