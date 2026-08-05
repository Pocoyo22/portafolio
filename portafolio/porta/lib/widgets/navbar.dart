import 'package:flutter/material.dart';

import '../navigation/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../services/auth_service.dart';
import '../storage/secure_storage_service.dart';

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),

      child: width > 800 ? _desktopMenu(context) : _mobileMenu(),
    );
  }

  Widget _desktopMenu(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        const Text(
          "EZ",

          style: TextStyle(
            color: AppColors.text,

            fontSize: 22,

            fontWeight: FontWeight.bold,
          ),
        ),

        Row(
          children: [
            _navItem("Inicio"),

            _navItem("Sobre mí"),

            _navItem("Habilidades"),

            _navItem("Proyectos"),

            _navItem("Contacto"),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),

              child: ElevatedButton(
                onPressed: () async {
                  final authService = AuthService(
                    storage: SecureStorageService(),
                  );

                  await authService.logout();

                  if (context.mounted) {
                    Navigator.pushReplacementNamed(context, AppRoutes.login);
                  }
                },

                child: const Text("Cerrar sesión"),
              ),
            ),
          ],
        ),
      ],
    );
  }
  Widget _mobileMenu() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        const Text(
          "Emily Zamora",

          style: TextStyle(
            color: AppColors.text,

            fontSize: 20,

            fontWeight: FontWeight.bold,
          ),
        ),

        IconButton(
          onPressed: () {},

          icon: const Icon(Icons.menu, color: AppColors.text),
        ),
      ],
    );
  }
  Widget _navItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),

      child: TextButton(
        onPressed: () {},

        child: Text(text, style: const TextStyle(color: AppColors.text)),
      ),
    );
  }
}
