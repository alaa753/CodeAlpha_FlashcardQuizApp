import 'package:flutter/material.dart';

class AddFlashcardScreen extends StatefulWidget {
  final String? question;
  final String? answer;

  const AddFlashcardScreen({super.key, this.question, this.answer});

  @override
  State<AddFlashcardScreen> createState() => _AddFlashcardScreenState();
}

class _AddFlashcardScreenState extends State<AddFlashcardScreen> {
  late TextEditingController questionController;
  late TextEditingController answerController;

  bool get isEditing => widget.question != null;

  @override
  void initState() {
    super.initState();

    questionController = TextEditingController(text: widget.question ?? '');

    answerController = TextEditingController(text: widget.answer ?? '');
  }

  void saveFlashcard() {
    final question = questionController.text.trim();
    final answer = answerController.text.trim();

    if (question.isEmpty || answer.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in both fields.')),
      );
      return;
    }

    Navigator.pop(context, {'question': question, 'answer': answer});
  }

  @override
  void dispose() {
    questionController.dispose();
    answerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F1E8),
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Flashcard' : 'Add Flashcard',
          style: const TextStyle(
            color: Color(0xFF49382D),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFF7F1E8),
        foregroundColor: const Color(0xFF49382D),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Question',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF49382D),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: questionController,
              decoration: InputDecoration(
                hintText: 'Enter your question',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Answer',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF49382D),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: answerController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Enter your answer',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveFlashcard,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF49382D),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(isEditing ? 'Save Changes' : 'Save Flashcard'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
