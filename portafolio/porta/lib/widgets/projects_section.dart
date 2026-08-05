import 'package:flutter/material.dart';
import 'project_card.dart';
import '../core/theme/app_colors.dart';
import '../models/project_model.dart';


class ProjectsSection extends StatelessWidget {

  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {

    final projects = [

      const ProjectModel(

        title: "TransiKids",

        description:
        "Aplicación para gestionar rutas "
        "y asegurar la seguridad de los niños.",

        technology:
        "Flutter - Dart",

      ),
      const ProjectModel(

        title: "PEAE",

        description:
        "Aplicación para gestionar pedidos "
        "y servicios de entrega.",

        technology:
        "Flutter - SQL",
      ),
      const ProjectModel(

        title: "Portafolio",

        description:
        "Aplicación para mostrar mis proyectos "
        "y habilidades como desarrollador.",

        technology:
        "Flutter - Dart",
      ),
        
      const ProjectModel(

        title: "prueba",

        description:
        "solo es para que quede completo y centrado :)",

        technology:
        "",),
    ];
    return Container(

      padding: const EdgeInsets.symmetric(

        horizontal: 60,

        vertical: 50,

      ),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          const Text(

            "Proyectos",

            style: TextStyle(

              color: AppColors.secondary,

              fontSize: 32,

              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Wrap(

            spacing: 140,
            children: projects.map((project) {


              return ProjectCard(

                project: project,

              );
            }).toList(),
          )
        ],
      ),
    );
  }
}