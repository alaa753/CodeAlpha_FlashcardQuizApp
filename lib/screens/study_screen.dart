import 'package:flutter/material.dart';

import '../models/flashcard.dart';
import '../widgets/flashcard_widget.dart';

class StudyScreen extends StatefulWidget {
  final List<Flashcard> flashcards;

  const StudyScreen({super.key, required this.flashcards});

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  int currentIndex = 0;
  bool showAnswer = false;
  bool isCompleted = false;

  static const Color backgroundColor = Color(0xFFF7F1E8);
  static const Color brownColor = Color(0xFF49382D);
  static const Color tanColor = Color(0xFFD8C3A5);

  void nextCard() {
    if (currentIndex < widget.flashcards.length - 1) {
      setState(() {
        currentIndex++;
        showAnswer = false;
      });
    } else {
      setState(() {
        isCompleted = true;
      });
    }
  }

  void previousCard() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
        showAnswer = false;
      });
    }
  }

  void restartStudy() {
    setState(() {
      currentIndex = 0;
      showAnswer = false;
      isCompleted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalCards = widget.flashcards.length;
    final progress = isCompleted ? 1.0 : (currentIndex + 1) / totalCards;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: brownColor),
        title: const Text(
          'Study Time',
          style: TextStyle(color: brownColor, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: isCompleted
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.emoji_events_rounded,
                      size: 90,
                      color: brownColor,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Amazing Work!',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: brownColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'You completed all your flashcards!',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: brownColor),
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: restartStudy,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Study Again'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: brownColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Keep learning! ✨',
                    style: TextStyle(
                      color: brownColor.withOpacity(0.75),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Your Progress',
                        style: TextStyle(
                          color: brownColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        '${currentIndex + 1} / $totalCards',
                        style: const TextStyle(
                          color: brownColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      backgroundColor: tanColor.withOpacity(0.4),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        brownColor,
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),

                  Expanded(
                    child: Center(
                      child: FlashcardWidget(
                        question: widget.flashcards[currentIndex].question,
                        answer: widget.flashcards[currentIndex].answer,
                        showAnswer: showAnswer,
                        onShowAnswer: () {
                          setState(() {
                            showAnswer = !showAnswer;
                          });
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: currentIndex == 0 ? null : previousCard,
                          icon: const Icon(Icons.arrow_back_rounded),
                          label: const Text('Previous'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: brownColor,
                            side: const BorderSide(color: brownColor),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: nextCard,
                          icon: Icon(
                            currentIndex == totalCards - 1
                                ? Icons.check_rounded
                                : Icons.arrow_forward_rounded,
                          ),
                          label: Text(
                            currentIndex == totalCards - 1 ? 'Finish' : 'Next',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: brownColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),
                ],
              ),
      ),
    );
  }
}
