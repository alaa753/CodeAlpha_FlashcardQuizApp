import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const FlashlyApp());
}

class FlashlyApp extends StatelessWidget {
  const FlashlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
