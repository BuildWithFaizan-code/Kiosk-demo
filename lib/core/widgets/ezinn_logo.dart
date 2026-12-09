import 'package:flutter/material.dart';

class EzinnLogo extends StatelessWidget {
  final double height;
  final Color? color;

  const EzinnLogo({
    super.key,
    this.height = 36.0,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/ezinn_logo.png',
      height: height,
      fit: BoxFit.contain,
      color: color,
      errorBuilder: (context, error, stackTrace) {
        return Text(
          'EZinn',
          style: TextStyle(
            fontSize: height * 0.6,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF735C00),
            letterSpacing: -0.5,
          ),
        );
      },
    );
  }
}
