import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:html_unescape/html_unescape.dart';
import 'package:quiz_app/controllers/question_controller.dart';

class QuestionPage extends StatelessWidget {
  final int amount;
  final int category;
  final String difficulty;

  QuestionPage({
    super.key,
    required this.amount,
    required this.category,
    required this.difficulty,
  });

  final QuestionController questionController = Get.put(QuestionController());

  @override
  Widget build(BuildContext context) {
    if (questionController.questions.isEmpty) {
      questionController.initializeQuiz(amount, category, difficulty);
    }

    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Obx(() => Text(
                  "${questionController.currentQuestionIndex.value + 1} / $amount",
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontSize: 20),
                )),
          ),
        ],
        title: Text("Quiz"),
        centerTitle: true,
      ),
      body: Obx(() {
        if (questionController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (questionController.questions.isEmpty) {
          return const Center(child: Text("No questions found."));
        }
        final unescape = HtmlUnescape();
        final question = questionController
            .questions[questionController.currentQuestionIndex.value];
        final questionText = unescape.convert(question.question);

        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Time Left: ${questionController.countdown.value}s",
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      )),
              const SizedBox(height: 20),

              // Question Text
              Text(
                "Q${questionController.currentQuestionIndex.value + 1}: $questionText",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w500,
                    fontSize: 25),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),

              // Answer Options
              Expanded(
                child: ListView(
                  children: question.allAnswers.map((answer) {
                    bool isSelected =
                        questionController.selectedAnswer.value == answer;
                    Color answerColor = Colors.white;

                    if (questionController.isAnswered.value) {
                      if (answer == questionController.correctAnswer.value) {
                        answerColor = Colors.green;
                      } else if (isSelected) {
                        answerColor = Colors.red;
                      }
                    }

                    return GestureDetector(
                      onTap: () {
                        questionController.selectAnswer(answer);
                      },
                      child: Card(
                        elevation: isSelected ? 8 : 4,
                        color: answerColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                          side: BorderSide(
                            color: isSelected
                                ? Theme.of(context).colorScheme.primary
                                : Colors.grey.shade300,
                            width: 2,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Center(
                            child: Text(
                              answer,
                              style: TextStyle(
                                fontSize: 18,
                                color: isSelected
                                    ? Colors.white
                                    : Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        );
      }),
    );
  }
}
