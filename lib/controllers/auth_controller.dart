import 'package:get/get.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {
  final username = ''.obs;
  final password = ''.obs;

  void login(String user, String pass) {
    if (user == "admin" && pass == "123") {
      Get.offAllNamed(AppRoutes.dashboard);
    } else {
      Get.snackbar("Error", "Username atau password salah");
    }
  }
}
