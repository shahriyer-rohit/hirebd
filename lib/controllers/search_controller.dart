import 'package:get/get.dart';
import 'package:hire_bd/models/provider_model.dart';
import 'package:hire_bd/models/category_model.dart';
import 'package:hire_bd/controllers/home_controller.dart';

class SearchController extends GetxController {
  final RxString query = ''.obs;
  final RxList<ProviderModel> filteredProviders = <ProviderModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    final home = Get.find<HomeController>();
    filteredProviders.assignAll(home.providers);
  }

  void updateQuery(String searchQuery) {
    query.value = searchQuery;
    final home = Get.find<HomeController>();
    
    if (searchQuery.isEmpty) {
      filteredProviders.assignAll(home.providers);
      return;
    }

    final lowerQuery = searchQuery.toLowerCase();
    filteredProviders.assignAll(
      home.providers.where((provider) {
        if (provider.name.toLowerCase().contains(lowerQuery)) return true;
        if (provider.serviceName.toLowerCase().contains(lowerQuery)) return true;
        
        final category = home.categories.firstWhere(
          (cat) => cat.id == provider.categoryId,
          orElse: () => CategoryModel(id: '', name: '', icon: '', color: ''),
        );
        if (category.name.toLowerCase().contains(lowerQuery)) return true;
        
        return false;
      }).toList(),
    );
  }

  void clearSearch() {
    query.value = '';
    final home = Get.find<HomeController>();
    filteredProviders.assignAll(home.providers);
  }
}
