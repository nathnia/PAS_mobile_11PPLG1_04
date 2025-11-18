import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_04/controllers/auth_controller.dart';
import 'package:pas_mobile_11pplg1_04/controllers/mainmenu_controller.dart';
import 'package:pas_mobile_11pplg1_04/controllers/store_controller.dart';

class MainmenuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainmenuController>(() => MainmenuController());
    Get.lazyPut<AuthController>(() => AuthController());
    Get.lazyPut<StoreController>(() => StoreController());
    // Get.lazyPut<AuthorsController>(() => AuthorsController());
  }
}
