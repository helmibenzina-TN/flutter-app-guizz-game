import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:quiz_app/controllers/category_controller.dart';
import 'package:quiz_app/pages/question_page.dart';

class StartQuizPage extends StatefulWidget {
  const StartQuizPage({super.key});

  @override
  State<StartQuizPage> createState() => _StartQuizPageState();
}

class _StartQuizPageState extends State<StartQuizPage> {
  final CategoryController categoryController = Get.put(CategoryController());
  int? selectedCategoryId;

  String selectedDifficulty = 'Easy';
  int questionNumber = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Start Quiz"),
        centerTitle: true,
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: SvgPicture.asset(
                  "images/Collaboration-amico.svg",
                  height: 250,
                ),
              ),
              // Category List
              Text(
                "Categories",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
              const SizedBox(height: 10),
              Obx(() {
                if (categoryController.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (categoryController.categories.isEmpty) {
                  return const Text("No categories found");
                }
                return SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: categoryController.categories.map((category) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(category.name ?? ''),
                          selectedColor: Theme.of(context).colorScheme.primary,
                          backgroundColor:
                              Theme.of(context).colorScheme.secondary,
                          labelStyle: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          selected: selectedCategoryId == category.id,
                          onSelected: (selected) {
                            setState(() {
                              selectedCategoryId = selected ? category.id : null;
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),
                );
              }),

              const SizedBox(height: 30),

              // Difficulty Dropdown
              Text(
                "Difficulty",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
              const SizedBox(height: 10),
              DropdownButton<String>(
                value: selectedDifficulty,
                items: <String>['Easy', 'Medium', 'Hard']
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    selectedDifficulty = newValue!;
                  });
                },
              ),

              const SizedBox(height: 30),

              // Question Number Selector
              Text(
                "Number of Questions",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
              const SizedBox(height: 10),
              Slider(
                value: questionNumber.toDouble(),
                min: 1,
                max: 50,
                divisions: 50,
                label: questionNumber.toString(),
                activeColor: Theme.of(context).colorScheme.primary,
                inactiveColor: Theme.of(context).colorScheme.secondary,
                onChanged: (double newValue) {
                  setState(() {
                    questionNumber = newValue.toInt();
                  });
                },
              ),

              const SizedBox(height: 30),

              // Start Button
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    print('selected category:$selectedCategoryId');
                    print('selected difficulty:$selectedDifficulty');
                    print('questions number:$questionNumber');
                    if (selectedCategoryId != null) {
                      Get.to(() => QuestionPage(
                            amount: questionNumber,
                            category: selectedCategoryId!,
                            difficulty: selectedDifficulty.toLowerCase(),
                          ));
                    } else {
                      Get.snackbar("Error", "Please select a category");
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                  ),
                  child: const Text(
                    "Start Quiz",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
