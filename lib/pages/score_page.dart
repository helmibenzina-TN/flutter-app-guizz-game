import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:html_unescape/html_unescape.dart';
import 'package:quiz_app/controllers/question_controller.dart';
import 'package:quiz_app/pages/home_page.dart';
import 'package:quiz_app/pages/start_quiz_page.dart';

class ScorePage extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final List<bool> answerResults;

  const ScorePage({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.answerResults,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Quiz Results"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Your Score: $score / $totalQuestions",
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ListView.builder(
                itemCount: totalQuestions,
                itemBuilder: (context, index) {
                  final question =
                      Get.find<QuestionController>().questions[index];
                  final unescape = HtmlUnescape();
                  final questionText = unescape.convert(question.question);

                  final isCorrect = answerResults[index];
                  return ListTile(
                    title: Text("Q${index + 1}: $questionText"),
                    subtitle: Text(
                      isCorrect ? "Correct" : "Incorrect",
                      style: TextStyle(
                          color: isCorrect ? Colors.green : Colors.red),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Get.delete<QuestionController>();
                    Get.to(() => HomePage());
                  },
                  child: const Text("Home"),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                    Get.delete<QuestionController>();
                    Get.to(() => StartQuizPage());
                  },
                  child: const Text("Replay"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
