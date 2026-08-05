import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final skills = ["Flutter", "Dart", "GitHub", "SQL", "python", "HTML"];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            "Habilidades",

            style: TextStyle(
              color: AppColors.secondary,

              fontSize: 32,

              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Wrap(
            spacing: 202,

            children: skills.map((skill) {
              return Container(
                width: 130,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.card,

                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text(
                    skill,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}