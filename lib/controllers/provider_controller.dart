import 'package:get/get.dart';
import 'package:hire_bd/models/provider_model.dart';

class ProviderController extends GetxController {
  final Rxn<ProviderModel> selectedProvider = Rxn<ProviderModel>();

  void selectProvider(ProviderModel provider) {
    selectedProvider.value = provider;
  }

  void clearSelection() {
    selectedProvider.value = null;
  }
}
