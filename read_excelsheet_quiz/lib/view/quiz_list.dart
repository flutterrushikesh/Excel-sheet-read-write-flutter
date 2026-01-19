import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/quiz_controller.dart';
import 'play_quiz.dart';

class QuizListView extends GetView<StudentQuizController> {
  const QuizListView({super.key});

  @override
  Widget build(BuildContext context) {
    controller.loadQuizzes();

    return Scaffold(
      appBar: AppBar(title: const Text("Quizzes")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.quizzes.isEmpty) {
          return const Center(child: Text("No quizzes available"));
        }

        return ListView.builder(
          itemCount: controller.quizzes.length,
          itemBuilder: (_, i) {
            final quiz = controller.quizzes[i];

            return Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                title: Text(quiz.title),
                trailing: const Icon(Icons.play_arrow),
                onTap: () async {
                  await controller.loadQuestions('quiz123');
                  Get.to(() => QuizPlayView(title: quiz.title));
                },
              ),
            );
          },
        );
      }),
    );
  }
}
