import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class DocketController extends GetxController {
  final RxString searchText = ''.obs;

  final TextEditingController searchController = TextEditingController();

  void updateSearch(String value) {
    searchText.value = value;
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
