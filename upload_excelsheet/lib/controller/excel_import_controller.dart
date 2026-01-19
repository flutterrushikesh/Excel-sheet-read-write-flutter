import 'dart:io';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:upload_excelsheet/model/quiz_questions_model.dart';

class AdminQuizExcelController extends GetxController {
  Rx<File?> excelFile = Rx<File?>(null);
  RxBool uploading = false.obs;
  RxInt uploadedCount = 0.obs;

  /// Pick Excel file
  Future<void> pickExcel() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx'],
    );

    if (result != null) {
      excelFile.value = File(result.files.single.path!);
    }
  }

  /// Read Excel & Upload Questions
  Future<void> uploadQuestionsFromExcel({
    required String courseId, // Flutter
    required String subTopicId, // dart_basic
    required String quizId, // quiz1
    required String quizTitle,
  }) async {
    final quizRef = FirebaseFirestore.instance
        .collection("courses")
        .doc(courseId)
        .collection("subTopics")
        .doc(subTopicId)
        .collection("quizzes")
        .doc(quizId);

    // ✅ Ensure quiz document exists
    await quizRef.set({
      "title": quizTitle,
      "createdAt": FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    final bytes = excelFile.value!.readAsBytesSync();
    final excel = Excel.decodeBytes(bytes);
    final sheet = excel.tables[excel.tables.keys.first]!;

    for (int i = 1; i < sheet.rows.length; i++) {
      final row = sheet.rows[i];
      if (row.isEmpty || row[0]?.value == null) continue;

      final question = QuizQuestionModel.fromExcelRow(row);

      await quizRef.collection("questions").add(question.toFirestore());
    }
  }
}
