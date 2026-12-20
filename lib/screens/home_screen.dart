import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/flashcard.dart';
import '../widgets/empty_state.dart';
import '../widgets/custom_button.dart';
import 'add_flashcard_screen.dart';
import 'study_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Flashcard> flashcards = [];

  static const Color backgroundColor = Color(0xFFF7F1E8);
  static const Color brownColor = Color(0xFF49382D);
  static const Color tanColor = Color(0xFFD8C3A5);

  @override
  void initState() {
    super.initState();
    loadFlashcards();
  }

  // Load saved flashcards
  Future<void> loadFlashcards() async {
    final prefs = await SharedPreferences.getInstance();

    final savedData = prefs.getString('flashcards');

    if (savedData != null) {
      final List<dynamic> decodedData = jsonDecode(savedData);

      if (!mounted) return;

      setState(() {
        flashcards.clear();

        flashcards.addAll(
          decodedData.map(
            (item) => Flashcard.fromJson(Map<String, dynamic>.from(item)),
          ),
        );
      });
    }
  }

  // Save flashcards
  Future<void> saveFlashcards() async {
    final prefs = await SharedPreferences.getInstance();

    final encodedData = jsonEncode(
      flashcards.map((card) => card.toJson()).toList(),
    );

    await prefs.setString('flashcards', encodedData);
  }

  Future<void> addNewFlashcard() async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(builder: (context) => const AddFlashcardScreen()),
    );

    if (result != null) {
      setState(() {
        flashcards.add(
          Flashcard(
            id: DateTime.now().millisecondsSinceEpoch,
            question: result['question']!,
            answer: result['answer']!,
          ),
        );
      });

      await saveFlashcards();
    }
  }

  Future<void> editFlashcard(int index) async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (context) => AddFlashcardScreen(
          question: flashcards[index].question,
          answer: flashcards[index].answer,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        flashcards[index].question = result['question']!;
        flashcards[index].answer = result['answer']!;
      });

      await saveFlashcards();
    }
  }

  Future<void> deleteFlashcard(int index) async {
    setState(() {
      flashcards.removeAt(index);
    });

    await saveFlashcards();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Flashcard deleted successfully')),
    );
  }

  void startStudying() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StudyScreen(flashcards: flashcards),
      ),
    );
  }

  Widget buildFlashcardItem(int index) {
    final flashcard = flashcards[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tanColor.withOpacity(0.6)),
        boxShadow: [
          BoxShadow(
            color: brownColor.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.style_rounded,
                color: brownColor,
                size: 23,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FLASHCARD ${index + 1}',
                    style: const TextStyle(
                      color: brownColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    flashcard.question,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: brownColor,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => editFlashcard(index),
              icon: const Icon(Icons.edit_outlined),
              color: brownColor,
              tooltip: 'Edit',
            ),
            IconButton(
              onPressed: () => deleteFlashcard(index),
              icon: const Icon(Icons.delete_outline_rounded),
              color: Colors.brown,
              tooltip: 'Delete',
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Flashly',
          style: TextStyle(
            color: brownColor,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            const Text(
              'Welcome to Flashly 👋',
              style: TextStyle(
                color: brownColor,
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Learn something new every day.',
              style: TextStyle(
                color: brownColor.withOpacity(0.7),
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: tanColor,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.auto_stories_rounded,
                    color: brownColor,
                    size: 30,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Your Flashcards',
                          style: TextStyle(color: brownColor, fontSize: 14),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${flashcards.length}',
                          style: const TextStyle(
                            color: brownColor,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Expanded(
              child: flashcards.isEmpty
                  ? const EmptyState()
                  : ListView.builder(
                      itemCount: flashcards.length,
                      itemBuilder: (context, index) {
                        return buildFlashcardItem(index);
                      },
                    ),
            ),
            if (flashcards.isNotEmpty) ...[
              CustomButton(
                text: 'Start Studying',
                icon: Icons.school_rounded,
                onPressed: startStudying,
              ),
              const SizedBox(height: 12),
            ],
            CustomButton(
              text: 'Add New Flashcard',
              icon: Icons.add_rounded,
              onPressed: addNewFlashcard,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
