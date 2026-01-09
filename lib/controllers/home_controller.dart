import 'package:get/get.dart';
import 'package:hire_bd/models/category_model.dart';
import 'package:hire_bd/models/provider_model.dart';
import 'package:hire_bd/services/data_service.dart';

class HomeController extends GetxController {
  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxList<ProviderModel> providers = <ProviderModel>[].obs;
  final RxBool isLoading = true.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    try {
      isLoading.value = true;
      error.value = '';
      
      await DataService.loadData();
      
      categories.assignAll(DataService.getCategories());
      providers.assignAll(DataService.getProviders());
      
      isLoading.value = false;
    } catch (e) {
      error.value = 'Failed to load data: $e';
      isLoading.value = false;
    }
  }

  Future<void> refresh() async {
    await DataService.reloadData();
    await loadData();
  }
}
