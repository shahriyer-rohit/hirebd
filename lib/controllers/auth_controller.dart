import 'package:get/get.dart';

class AuthController extends GetxController {
  final RxBool isLoggedIn = false.obs;
  final RxString userName = ''.obs;

  void login(String name) {
    userName.value = name;
    isLoggedIn.value = true;
  }

  void logout() {
    userName.value = '';
    isLoggedIn.value = false;
  }
}
