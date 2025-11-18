import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_04/controllers/mainmenu_controller.dart';
import 'package:pas_mobile_11pplg1_04/pages/bookmark_page.dart';
import 'package:pas_mobile_11pplg1_04/pages/store_page.dart';
import 'profile_page.dart';

class MainmenuPage extends StatelessWidget {
  MainmenuPage({super.key});

  final MainmenuController homeController = Get.find<MainmenuController>();

  final List<Widget> pages = [ StorePage(), BookmarkPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: pages[homeController.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: homeController.currentIndex.value,
          onTap: (index) => homeController.changeTab(index),
          selectedItemColor: Color.fromRGBO(68, 94, 145, 1),
          unselectedItemColor: Colors.grey.shade600,
          backgroundColor: Colors.white,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Store'),
            BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Bookmark'),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}