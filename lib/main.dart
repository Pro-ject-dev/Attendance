// import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:swagatham/pages/login_page/controller/login_controller.dart';
import 'package:swagatham/routes.dart';
import 'package:swagatham/sdtorage_manager.dart';
import 'package:swagatham/service_config.dart';

import 'service/vender_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // HttpClientConc.init();

  HttpClient.init();

  SharedPreferences _sharedPref = await SharedPreferences.getInstance();
  StorageManager.init(_sharedPref);
  await Get.putAsync(() => VenderService().init());
  // await Get.putAsync(() => VenderServiceWarden().init());

  Get.put(Logincontroller(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(textTheme: GoogleFonts.robotoTextTheme()),

          title: 'Amrita Attendance',
          initialRoute: AppRoutes.initial,
          getPages: AppRoutes.routes,
        );
      },
    );
  }
}
