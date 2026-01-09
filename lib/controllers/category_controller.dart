import 'package:get/get.dart';
import 'package:hire_bd/models/provider_model.dart';
import 'package:hire_bd/controllers/home_controller.dart';

class CategoryController extends GetxController {
  final RxString selectedCategoryId = ''.obs;
  final RxList<ProviderModel> filteredProviders = <ProviderModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    final home = Get.find<HomeController>();
    filteredProviders.assignAll(home.providers);
  }

  void selectCategory(String? categoryId) {
    selectedCategoryId.value = categoryId ?? '';
    final home = Get.find<HomeController>();
    
    if (categoryId == null || categoryId.isEmpty) {
      filteredProviders.assignAll(home.providers);
    } else {
      filteredProviders.assignAll(
        home.providers.where((p) => p.categoryId == categoryId).toList(),
      );
    }
  }

  void clearFilter() {
    selectedCategoryId.value = '';
    final home = Get.find<HomeController>();
    filteredProviders.assignAll(home.providers);
  }
}
