import 'package:get/get.dart';
import '../controllers/todo_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TodoController>(() => TodoController(), fenix: true);
  }
}

