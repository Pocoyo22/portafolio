import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';


class ContactSection extends StatelessWidget {

  const ContactSection({super.key});


  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.symmetric(
        horizontal: 60,
        vertical: 50,
      ),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          const Text(

            "Contacto",

            style: TextStyle(

              color: AppColors.secondary,

              fontSize: 32,

              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          Container(

            padding: const EdgeInsets.all(25),

            decoration: BoxDecoration(

              color: AppColors.card,

              borderRadius: BorderRadius.circular(20),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                _contactItem(
                  Icons.email,
                  "Correo",
                  "copiadesde2025@gmail.com",
                ),

                const SizedBox(height: 15),

                _contactItem(
                  Icons.code,
                  "GitHub",
                  "github.com/Pocoyo22",
                ),
                const SizedBox(height: 15),
              ],
            ),

          ),
        ],
      ),
    );
  }
  Widget _contactItem(

      IconData icon,

      String title,

      String value,

      ) {

    return Row(

      children: [

        Icon(

          icon,

          color: AppColors.secondary,
        ),

        const SizedBox(width: 15),

        Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(

              title,

              style: const TextStyle(

                color: AppColors.text,

                fontWeight: FontWeight.bold,

              ),
            ),

            Text(
              value,
              style: const TextStyle(

                color: Colors.white70,

              ),
            ),
          ],
        ),
      ],
    );
  }
}