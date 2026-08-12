 import 'package:get/get.dart';
import 'package:swagatham/pages/home_page/binding/home_binding.dart';
import 'package:swagatham/pages/home_page/view/home_page.dart';
import 'package:swagatham/pages/login_page/view/login_page.dart';

import 'middleware/login_middleware.dart';
 class AppRoutes {
   static  String initial = "/initial";
   static  String homePage = "/home_page";


static List<GetPage> routes = [
    GetPage(
      name: initial,
      page: () => LoginScreen(),
      middlewares: [LoginMiddleware()],
      transition: Transition.noTransition,
    ),
      GetPage(
      name: homePage,
      page: () => HomeScreen(),
      binding: HomeBinding(),
      // middlewares: [LoginMiddleware()],
      transition: Transition.noTransition,
    ),
 ];
 }