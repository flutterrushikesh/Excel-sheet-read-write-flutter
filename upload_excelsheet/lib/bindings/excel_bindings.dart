import 'package:get/get.dart';
import 'package:upload_excelsheet/controller/excel_import_controller.dart';

class AdminExcelBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AdminQuizExcelController());
  }
}
