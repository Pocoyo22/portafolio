import 'package:flutter/material.dart';

import '../widgets/navbar.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/contact_section.dart';

import '../navigation/scroll_controller_service.dart';
import '../core/constants/app_constants.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ScrollControllerService scrollService;

  @override
  void initState() {
    super.initState();

    scrollService = ScrollControllerService();
  }

  @override
  void dispose() {
    scrollService.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        controller: scrollService.controller,

        child: Column(
          children: [
            const Navbar(),

            HeroSection(
              onProjects: () {
                scrollService.scrollTo(AppConstants.projectsPosition);
              },

              onContact: () {
                scrollService.scrollTo(AppConstants.contactPosition);
              },
            ),

            const AboutSection(),

            const SkillsSection(),

            const ProjectsSection(),

            const ContactSection(),
          ],
        ),
      ),
    );
  }
}
