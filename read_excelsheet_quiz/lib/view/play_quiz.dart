import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/quiz_controller.dart';
import 'quiz_result.dart';

class QuizPlayView extends GetView<StudentQuizController> {
  final String title;
  const QuizPlayView({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Obx(() {
        if (controller.questions.isEmpty) {
          return const Center(child: Text("No questions"));
        }

        final q = controller.questions[controller.currentIndex.value];

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Q${controller.currentIndex.value + 1}. ${q.question}",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              ...List.generate(q.options.length, (i) {
                return RadioListTile(
                  value: i,
                  groupValue: controller.selectedOption.value,
                  title: Text(q.options[i]),
                  onChanged: (v) => controller.selectOption(i),
                );
              }),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    if (controller.currentIndex.value ==
                        controller.questions.length - 1) {
                      Get.off(
                        () => QuizResultView(
                          score: controller.score.value,
                          total: controller.questions.length,
                        ),
                      );
                    } else {
                      controller.nextQuestion();
                    }
                  },
                  child: const Text("Next"),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
