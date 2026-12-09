import 'package:flutter/material.dart';

class KioskWebFrame extends StatelessWidget {
  final Widget child;

  const KioskWebFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    // Render full-bleed responsive layout across desktop and mobile web viewports
    // so every page's built-in LayoutBuilder rules adapt naturally without dark letterbox bars.
    return child;
  }
}
