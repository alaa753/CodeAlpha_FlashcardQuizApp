import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.style_outlined, size: 75, color: Color(0xFFD8C3A5)),

          const SizedBox(height: 20),

          const Text(
            'No Flashcards Yet!',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF49382D),
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Start creating your first flashcard.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: Colors.brown),
          ),
        ],
      ),
    );
  }
}
