import 'dart:developer';

import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/quiz_model.dart';
import '../model/question_model.dart';

class StudentQuizController extends GetxController {
  RxList<QuizModel> quizzes = <QuizModel>[].obs;
  RxList<QuestionModel> questions = <QuestionModel>[].obs;

  RxInt currentIndex = 0.obs;
  RxInt selectedOption = (-1).obs;
  RxInt score = 0.obs;
  RxBool isLoading = true.obs;

  /// Load quiz list

  @override
  void onInit() {
    super.onInit();
    log("🔥 StudentQuizController onInit called");
    loadQuizzes();
  }

  Future<void> loadQuizzes() async {
    print("➡️ loadQuizzes called");

    final snapshot = await FirebaseFirestore.instance
        .collection("quizzes") // ✅ ROOT collection
        .get();

    print("📦 Quiz count = ${snapshot.docs.length}");

    quizzes.value = snapshot.docs.map((doc) {
      print("QUIZ => ${doc.id} | ${doc.data()}");

      return QuizModel(
        id: doc.id,
        title: doc.data()['title'] ?? 'Untitled Quiz',
      );
    }).toList();
  }

  /// Load questions of selected quiz
  Future<void> loadQuestions(String quizId) async {
    log("Loading questions for quiz: $quizId");
    final snapshot = await FirebaseFirestore.instance
        .collection("quizzes")
        .doc(quizId)
        .collection("questions")
        .get();

    questions.value = snapshot.docs
        .map((doc) => QuestionModel.fromFirestore(doc.data()))
        .toList();

    currentIndex.value = 0;
    selectedOption.value = -1;
    score.value = 0;
  }

  void selectOption(int index) {
    selectedOption.value = index;
  }

  void nextQuestion() {
    if (selectedOption.value == questions[currentIndex.value].correctIndex) {
      score.value++;
    }

    selectedOption.value = -1;
    currentIndex.value++;
  }
}
