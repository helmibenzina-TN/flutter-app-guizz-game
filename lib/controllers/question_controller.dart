import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quiz_app/models/question_model.dart';
import 'package:quiz_app/pages/score_page.dart';

class QuestionController extends GetxController {
  var isLoading = false.obs;
  var questions = <Question>[].obs;
  var currentQuestionIndex = 0.obs;
  var selectedAnswer = "".obs;
  var isAnswered = false.obs;
  var isCorrect = false.obs;
  var timer = 10.obs;
  var countdown = 10.obs;
  late RxString correctAnswer;
  late RxBool showFeedback;
  Timer? activeTimer;
  int? amount;
  int? category;
  String? difficulty;
  int score = 0;
  List<bool> answerResults = [];
  
  // Add audio player
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void onInit() {
    showFeedback = false.obs;
    super.onInit();
    // Configure audio player
    _configureAudioPlayer();
    if (amount != null && category != null && difficulty != null) {
      fetchQuestions(amount!, category!, difficulty!);
    }
  }

  Future<void> _configureAudioPlayer() async {
    // Set global audio player settings
    await AudioPlayer.global.setGlobalAudioContext(
      const AudioContext(
        android: AudioContextAndroid(
          contentType: AndroidContentType.music,
          usageType: AndroidUsageType.game,
        ),
        iOS: AudioContextIOS(
          category: AVAudioSessionCategory.ambient,
          options: [AVAudioSessionOptions.mixWithOthers],
        ),
      ),
    );
  }

  @override
  void onClose() {
    _audioPlayer.dispose();
    super.onClose();
  }

  void initializeQuiz(int amount, int category, String difficulty) {
    this.amount = amount;
    this.category = category;
    this.difficulty = difficulty;
    fetchQuestions(amount, category, difficulty);
  }

  Future<void> fetchQuestions(
      int amount, int category, String difficulty) async {
    try {
      isLoading(true);
      final response = await http.get(
        Uri.parse(
            "https://opentdb.com/api.php?amount=$amount&category=$category&difficulty=$difficulty"),
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        questions.value = QuestionResponse.fromJson(jsonData).results;
        selectedAnswer.value = "";
        correctAnswer = questions[0].correctAnswer.obs;
        startTimer();
      } else {
        Get.snackbar("Error", "Failed to load questions");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    } finally {
      isLoading(false);
    }
  }

  void startTimer() {
    activeTimer?.cancel();
    countdown.value = timer.value;
    activeTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value > 0) {
        countdown.value--;
      } else {
        timer.cancel();
        checkAnswer("");
      }
    });
  }

  void selectAnswer(String answer) {
    if (!isAnswered.value) {
      selectedAnswer.value = answer;
      checkAnswer(answer);
    }
  }

  void checkAnswer(String answer) {
    isAnswered.value = true;
    isCorrect.value = (answer == correctAnswer.value);
    showFeedback.value = true;
    
    // Play sound based on answer correctness (only on non-web platforms)
    if (isCorrect.value) {
      score++;
      if (!kIsWeb) {  // Only play sound on non-web platforms
        _playCorrectSound();
      }
    } else {
      if (!kIsWeb) {  // Only play sound on non-web platforms
        _playWrongSound();
      }
    }
    
    answerResults.add(isCorrect.value);
    update();

    Future.delayed(const Duration(seconds: 1), () {
      showFeedback.value = false;
      nextQuestion();
    });
  }

  void _playCorrectSound() {
    try {
      if (kIsWeb) {
        _audioPlayer.play(AssetSource('sounds/correct.ogg'));
      } else {
        _audioPlayer.play(AssetSource('sounds/correct.mp3'));
      }
    } catch (e) {
      print('Error playing correct sound: $e');
    }
  }

  void _playWrongSound() {
    try {
      if (kIsWeb) {
        _audioPlayer.play(AssetSource('sounds/wrong.ogg'));
      } else {
        _audioPlayer.play(AssetSource('sounds/wrong.mp3'));
      }
    } catch (e) {
      print('Error playing wrong sound: $e');
    }
  }

  void nextQuestion() {
    if (currentQuestionIndex.value < questions.length - 1) {
      currentQuestionIndex.value++;
      selectedAnswer.value = "";
      isAnswered.value = false;
      correctAnswer.value = questions[currentQuestionIndex.value].correctAnswer;
      startTimer();
    } else {
      Get.to(ScorePage(
          score: score,
          totalQuestions: questions.length,
          answerResults: answerResults));
      activeTimer?.cancel();
    }
  }
}
