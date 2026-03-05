import 'package:get/get.dart';

class BookingController extends GetxController {
  RxString selectedDate = ''.obs;
  RxString selectedTime = ''.obs;

  // You might want form controllers here as well

  void selectTime(String date, String time) {
    selectedDate.value = date;
    selectedTime.value = time;
  }

  void requestBooking() {
    print(
        "Booking Requested for ${selectedDate.value} at ${selectedTime.value}");
    if (selectedDate.isEmpty || selectedTime.isEmpty) {
      Get.snackbar("Error", "Please select a date and time");
      return;
    }
    // Proceed with booking logic, then navigate
    Get.toNamed('/booking_status_screen');
  }
}
