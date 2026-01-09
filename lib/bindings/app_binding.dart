import 'package:get/get.dart';
import 'package:hire_bd/controllers/home_controller.dart';
import 'package:hire_bd/controllers/category_controller.dart';
import 'package:hire_bd/controllers/provider_controller.dart';
import 'package:hire_bd/controllers/search_controller.dart';
import 'package:hire_bd/controllers/auth_controller.dart';

class AppBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(HomeController(), permanent: true);
    Get.lazyPut<CategoryController>(() => CategoryController());
    Get.lazyPut<ProviderController>(() => ProviderController());
    Get.lazyPut<SearchController>(() => SearchController());
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
