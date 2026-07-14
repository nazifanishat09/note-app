import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/get_navigation.dart'; // Get.back() এর জন্য লাগবে
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../widgets/searchber.dart';
import 'home_controller.dart';

class DocketView extends GetView<DocketController> {
  const DocketView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DocketController());

    const primaryColor = Color(0xFF322E5C);
    const backgroundColor = Color(0xFFF9F6FC);

    return Scaffold(
      backgroundColor: backgroundColor,

      // ১. অ্যাপবার
      appBar: _buildAppBar(primaryColor),

      // ২. বাম পাশের ড্রয়ার (Drawer) যুক্ত করা হলো
      drawer: _buildLeftDrawer(primaryColor),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomSearchBar(
              controller: controller.searchController,
              onChanged: controller.updateSearch,
            ),
            Expanded(
              child: Center(
                child: Obx(
                      () => Text(
                    controller.searchText.isEmpty
                        ? 'No items to display'
                        : 'Searching for: ${controller.searchText.value}',
                    style: const TextStyle(color: Colors.black45),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildFAB(primaryColor),
    );
  }

  // অ্যাপবার মেথড
  PreferredSizeWidget _buildAppBar(Color primaryColor) {
    return AppBar(
      backgroundColor: primaryColor,
      elevation: 0,
      // leading বাটনটি সরিয়ে দেওয়া হয়েছে, ফ্লাটার অটোমেটিক ড্রয়ার ওপেন করার মেনু বাটন নিয়ে নেবে।
      iconTheme: const IconThemeData(color: Colors.white), // মেনু আইকন সাদা করার জন্য
      title: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'The Docket',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      centerTitle: true,
    );
  }

  // ৩. ড্রয়ার মেথড (Clean Code এর জন্য আলাদা করা হয়েছে)
  Widget _buildLeftDrawer(Color primaryColor) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: primaryColor),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: Color(0xFF322E5C), size: 35),
                ),
                SizedBox(height: 10),
                Text(
                  'The Docket App',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Color(0xFF322E5C)),
            title: const Text('Home'),
            onTap: () => Get.back(), // ড্রয়ার বন্ধ করার জন্য
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: Color(0xFF322E5C)),
            title: const Text('Settings'),
            onTap: () {
              // সেটিংস পেজের লজিক
            },
          ),
        ],
      ),
    );
  }

  // ফ্লোটিং অ্যাকশন বাটন মেথড
  Widget _buildFAB(Color primaryColor) {
    return FloatingActionButton(
      onPressed: () {},
      backgroundColor: primaryColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: const Icon(Icons.add, color: Colors.white, size: 28),
    );
  }
}