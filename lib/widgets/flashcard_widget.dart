import 'package:flutter/material.dart';

class FlashcardWidget extends StatelessWidget {
  final String question;
  final String answer;
  final bool showAnswer;
  final VoidCallback onShowAnswer;

  const FlashcardWidget({
    super.key,
    required this.question,
    required this.answer,
    required this.showAnswer,
    required this.onShowAnswer,
  });

  static const Color backgroundColor = Color(0xFFF7F1E8);
  static const Color brownColor = Color(0xFF49382D);
  static const Color tanColor = Color(0xFFD8C3A5);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 330),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: tanColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: brownColor.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              showAnswer ? 'ANSWER' : 'QUESTION',
              style: const TextStyle(
                color: brownColor,
                fontWeight: FontWeight.bold,
                fontSize: 12,
                letterSpacing: 1.5,
              ),
            ),
          ),

          const SizedBox(height: 35),

          Icon(
            showAnswer ? Icons.lightbulb_rounded : Icons.help_outline_rounded,
            size: 42,
            color: tanColor,
          ),

          const SizedBox(height: 20),

          Text(
            showAnswer ? answer : question,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: brownColor,
              fontSize: 21,
              fontWeight: FontWeight.w600,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 35),

          Text(
            showAnswer
                ? 'Tap below to see the question again'
                : 'Think about your answer first!',
            textAlign: TextAlign.center,
            style: TextStyle(color: brownColor.withOpacity(0.6), fontSize: 13),
          ),

          const SizedBox(height: 18),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onShowAnswer,
              icon: Icon(
                showAnswer
                    ? Icons.visibility_off_rounded
                    : Icons.visibility_rounded,
              ),
              label: Text(showAnswer ? 'Show Question' : 'Show Answer'),
              style: ElevatedButton.styleFrom(
                backgroundColor: brownColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
