class Flashcard {
  int id;
  String question;
  String answer;

  Flashcard({required this.id, required this.question, required this.answer});

  // Convert flashcard to JSON
  Map<String, dynamic> toJson() {
    return {'id': id, 'question': question, 'answer': answer};
  }

  // Create flashcard from JSON
  factory Flashcard.fromJson(Map<String, dynamic> json) {
    return Flashcard(
      id: json['id'],
      question: json['question'],
      answer: json['answer'],
    );
  }
}
