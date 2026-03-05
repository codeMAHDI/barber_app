import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';

class BookingDetailsController extends GetxController {
  void rescheduleBooking() {
    Get.toNamed(AppRoutes.bookingScreen);
  }
}
