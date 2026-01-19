import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upload_excelsheet/view/excel_import_view.dart';
import 'package:upload_excelsheet/bindings/excel_bindings.dart';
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
      home: AdminExcelView(quizId: "quiz123"),
      initialBinding: AdminExcelBinding(),
    );
  }
}
