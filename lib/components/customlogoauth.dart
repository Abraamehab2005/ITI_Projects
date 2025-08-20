import 'package:flutter/material.dart';

class CustomLogoAuth extends StatelessWidget {
  const CustomLogoAuth({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircleAvatar(
        radius: 50,
        backgroundImage: AssetImage(
          'assets/file_2025-08-20_13.39.22.png',
        ),
      ),
    );
  }
}
