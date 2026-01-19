import 'package:get/get.dart';
import '../controller/quiz_controller.dart';

class StudentQuizBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StudentQuizController());
  }
}
