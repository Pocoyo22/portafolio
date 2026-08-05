import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class HeroSection extends StatelessWidget {

  final VoidCallback onProjects;

  final VoidCallback onContact;


  const HeroSection({

    super.key,

    required this.onProjects,

    required this.onContact,

  });

  @override
  Widget build(BuildContext context) {

    final width = MediaQuery.of(context).size.width;

    return Container(

      padding: EdgeInsets.symmetric(

        horizontal: width > 800 ? 60 : 25,

        vertical: 60,
      ),

      child: width > 800

          ? _desktopLayout()

          : _mobileLayout(),
    );
  }

  Widget _desktopLayout(){

    return Row(

      mainAxisAlignment:
      MainAxisAlignment.spaceBetween,

      children: [

        Expanded(

          child: _content(),
        ),

        const SizedBox(width: 40),

        _codeCard(),

      ],
    );
  }

  Widget _mobileLayout(){

    return Column(

      children: [

        _content(),

        const SizedBox(height: 40),

        _codeCard(),
      ],
    );
  }

  Widget _content(){

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        const Text(

          "Hola, soy Emily",

          style: TextStyle(

            color: AppColors.secondary,

            fontSize: 24,

          ),
        ),

        const SizedBox(height: 15),

        const Text(

          "Desarrolladora Flutter\n"
          "y Tecnóloga en Análisis y Desarrollo de Software",

          style: TextStyle(

            color: AppColors.text,

            fontSize: 38,

            fontWeight: FontWeight.bold,

          ),
        ),

        const SizedBox(height: 20),

        const Text(

          "Creo aplicaciones móviles modernas "
          "con código limpio, arquitectura organizada "
          "y buenas prácticas de desarrollo.",

          style: TextStyle(

            color: Colors.white70,

            fontSize: 17,
          ),
        ),

        const SizedBox(height: 30),

        Row(
          children: [

            ElevatedButton(

              onPressed: onProjects,

              child: const Text(

                "Ver proyectos",

              ),
            ),

            const SizedBox(width: 15),

            OutlinedButton(

              onPressed: onContact,

              child: const Text(

                "Contactarme",

              ),
            ),
          ],
        )
      ],
    );
  }

  Widget _codeCard(){

    return Container(

      width: 250,

      height: 250,

      decoration: BoxDecoration(

        color: AppColors.card,

        borderRadius:
        BorderRadius.circular(30),
      ),

      child: const Icon(

        Icons.code,

        size: 100,

        color: AppColors.secondary,
      ),
    );
  }
}