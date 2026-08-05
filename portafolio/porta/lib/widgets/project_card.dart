import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../models/project_model.dart';


class ProjectCard extends StatelessWidget {

  final ProjectModel project;


  const ProjectCard({

    super.key,

    required this.project,

  });


  @override
  Widget build(BuildContext context) {


    return Container(
      width: 340,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: AppColors.card,

        borderRadius: BorderRadius.circular(20),

      ),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          const Icon(

            Icons.phone_android,

            color: AppColors.secondary,

            size: 40,

          ),


          const SizedBox(height: 10),



          Text(

            project.title,

            style: const TextStyle(

              color: AppColors.text,

              fontSize: 22,

              fontWeight: FontWeight.bold,

            ),

          ),



          const SizedBox(height: 10),



          Text(

            project.description,

            style: const TextStyle(

              color: Colors.white70,

              fontSize: 16,

              height: 1.4,

            ),

          ),


          Text(

            project.technology,

            style: const TextStyle(

              color: AppColors.secondary,

              fontSize: 14,

            ),

          ),


        ],

      ),

    );

  }

}