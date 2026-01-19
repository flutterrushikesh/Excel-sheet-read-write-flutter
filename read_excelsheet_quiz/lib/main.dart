import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:read_excelsheet_quiz/bindings/quiz_bindings.dart';
import 'package:read_excelsheet_quiz/view/quiz_list.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: QuizListView(),
      initialBinding: StudentQuizBinding(),
    );
  }
}
