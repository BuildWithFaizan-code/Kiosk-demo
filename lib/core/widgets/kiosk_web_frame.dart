import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class KioskWebFrame extends StatelessWidget {
  final Widget child;

  const KioskWebFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double screenWidth = constraints.maxWidth;
        final double screenHeight = constraints.maxHeight;

        // Desktop/Landscape browser detection (width > height or screenWidth > 600)
        final bool isDesktopLandscape = screenWidth > screenHeight || screenWidth > 600;

        if (kIsWeb && isDesktopLandscape) {
          return Scaffold(
            backgroundColor: const Color(0xFF1C1B1B), // Luxury dark obsidian backdrop
            body: Center(
              child: Container(
                width: 540.0,
                height: (screenHeight * 0.94).clamp(700.0, 1080.0),
                margin: const EdgeInsets.symmetric(vertical: 20.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFFCF9F8),
                  borderRadius: BorderRadius.circular(24.0),
                  border: Border.all(
                    color: const Color(0xFFD0C5AF).withValues(alpha: 0.8),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.5),
                      blurRadius: 40.0,
                      spreadRadius: 4.0,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: child,
              ),
            ),
          );
        }

        // Fluid 100% layout for mobile browser / portrait orientation
        return child;
      },
    );
  }
}
