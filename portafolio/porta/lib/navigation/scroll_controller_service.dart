import 'package:flutter/material.dart';

class ScrollControllerService {
  final ScrollController controller = ScrollController();

  void scrollTo(double position) {
    controller.animateTo(
      position,

      duration: const Duration(milliseconds: 700),

      curve: Curves.easeInOut,
    );
  }

  void dispose() {
    controller.dispose();
  }
}
