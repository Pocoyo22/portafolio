import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 50),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            "Sobre mí",

            style: TextStyle(
              color: AppColors.secondary,

              fontSize: 32,

              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(25),

            decoration: BoxDecoration(
              color: AppColors.card,

              borderRadius: BorderRadius.circular(20),
            ),

            child: const Text(
              "Estudiante de Análisis y Desarrollo de Software en el SENA. Me apasiona el desarrollo de aplicaciones móviles utilizando Flutter y Dart. Me enfoco en crear soluciones con código organizado, aplicando principios SOLID y buenas prácticas de desarrollo para construir proyectos escalables.",

              style: TextStyle(
                color: Colors.white70,

                fontSize: 18,

                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
