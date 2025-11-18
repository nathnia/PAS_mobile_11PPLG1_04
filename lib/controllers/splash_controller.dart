import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_04/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';


class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    checkLogin();
  }

  checkLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final savedToken = prefs.getString("token");
    
    await Future.delayed(Duration(seconds: 3)); 
    
    if (savedToken != null) {
      Get.offAllNamed(AppRoutes.mainMenu); 
    } else {
      Get.offAllNamed(AppRoutes.register); 
    }
  }
}
