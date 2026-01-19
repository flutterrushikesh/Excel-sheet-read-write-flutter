import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/excel_import_controller.dart';

class AdminExcelView extends GetView<AdminQuizExcelController> {
  final String quizId;
  const AdminExcelView({super.key, required this.quizId});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: const Text("Upload Quiz via Excel")),
      body: Center(
        child: Container(
          width: width > 600 ? 500 : double.infinity,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.table_chart, size: 80),

              const SizedBox(height: 20),

              Obx(
                () => OutlinedButton.icon(
                  icon: const Icon(Icons.upload_file),
                  label: Text(
                    controller.excelFile.value == null
                        ? "Select Excel File"
                        : "Excel Selected",
                  ),
                  onPressed: controller.pickExcel,
                ),
              ),

              const SizedBox(height: 20),

              Obx(
                () => SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: controller.uploading.value
                        ? null
                        : () => controller.uploadQuestionsFromExcel(
                            courseId: "courseId",
                            subTopicId: "subTopicId",
                            quizId: quizId,
                            quizTitle: "Quiz Title",
                          ),
                    child: controller.uploading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("Upload to Firebase"),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Obx(
                () => controller.uploadedCount.value == 0
                    ? const SizedBox()
                    : Text(
                        "Uploaded: ${controller.uploadedCount.value}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
