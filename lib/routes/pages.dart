import 'package:get/route_manager.dart';
import 'package:pas_mobile_11pplg1_04/bindings/auth_binding.dart';
import 'package:pas_mobile_11pplg1_04/bindings/mainmenu_binding.dart';
import 'package:pas_mobile_11pplg1_04/bindings/register_binding.dart';
import 'package:pas_mobile_11pplg1_04/bindings/splash_binding.dart';
import 'package:pas_mobile_11pplg1_04/pages/login_page.dart';
import 'package:pas_mobile_11pplg1_04/pages/mainmenu_page.dart';
import 'package:pas_mobile_11pplg1_04/pages/register_page.dart';
import 'package:pas_mobile_11pplg1_04/pages/splashscreen_page.dart';
import 'package:pas_mobile_11pplg1_04/routes/routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splashscreen,
      page: () => SplashscreenPage(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.mainMenu,
      page: () => MainmenuPage(),
      binding: MainmenuBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => RegisterPage(),
      binding: RegisterBinding(),
    ),
  ];
}
