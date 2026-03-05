import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';

class SalonDetailsController extends GetxController {
  RxMap<String, dynamic> salonData = <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      salonData.value = Map<String, dynamic>.from(Get.arguments as Map);
    }
  }

  void bookSeat() {
    Get.toNamed(AppRoutes.bookingScreen,
        arguments: Map<String, dynamic>.from(salonData));
  }
}
