import 'package:get/get.dart';

class BookingStatusController extends GetxController {
  void cancelRequest() {
    print("Booking Request Cancelled");
    Get.back(); // Or navigate to another appropriate screen
  }
}
