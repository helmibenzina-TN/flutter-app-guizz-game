import 'dart:math';

class Question {
  Question({
    required this.type,
    required this.difficulty,
    required this.category,
    required this.question,
    required this.correctAnswer,
    required this.incorrectAnswers,
  });

  final String type;
  final String difficulty;
  final String category;
  final String question;
  final String correctAnswer;
  final List<String> incorrectAnswers;
  late List<String> allAnswers;

  factory Question.fromJson(Map<String, dynamic> json) {
    final incorrectAnswers = List<String>.from(json["incorrect_answers"]);
    final correctAnswer = json["correct_answer"];
    List<String> allAnswers = [...incorrectAnswers, correctAnswer];
    allAnswers.shuffle(Random());

    return Question(
      type: json["type"],
      difficulty: json["difficulty"],
      category: json["category"],
      question: json["question"],
      correctAnswer: correctAnswer,
      incorrectAnswers: incorrectAnswers,
    )..allAnswers = allAnswers;
  }
}

class QuestionResponse {
  QuestionResponse({
    required this.responseCode,
    required this.results,
  });

  final int responseCode;
  final List<Question> results;

  factory QuestionResponse.fromJson(Map<String, dynamic> json) {
    return QuestionResponse(
      responseCode: json["response_code"],
      results:
          List<Question>.from(json["results"].map((x) => Question.fromJson(x))),
    );
  }
}
