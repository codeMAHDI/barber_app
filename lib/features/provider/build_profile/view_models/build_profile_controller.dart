import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';

class BuildProfileController extends GetxController {
  RxString selectedCategory = 'Barber'.obs;
  RxInt descCharCount = 0.obs;

  final RxList<String> categories =
      ['Barber', 'Lashes', 'Nails', 'Spa', 'Salon'].obs;

  void selectCategory(String cat) {
    selectedCategory.value = cat;
  }

  void onDescriptionChanged(String val) {
    descCharCount.value = val.length;
  }

  void completeSetup() {
    Get.offAllNamed(AppRoutes.providerNavBar);
  }
}
