import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';

class BookingStatusController extends GetxController {
  void cancelRequest() {
    print("Booking Request Cancelled");
    Get.offAllNamed(AppRoutes.salonDetailsScreen);
  }
}
