import 'package:get/get.dart';

class MyBookingsController extends GetxController {
  // You can also use a DefaultTabController in UI, but this is here just in case
  // we want to manage the selected tab index manually or fetch data based on tab.
  RxInt selectedTabIndex = 0.obs;

  void changeTab(int index) {
    selectedTabIndex.value = index;
    // Call API or filter data based on upcoming/history
  }
}
