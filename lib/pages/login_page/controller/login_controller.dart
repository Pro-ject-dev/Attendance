import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:swagatham/routes.dart';
import 'package:swagatham/sdtorage_manager.dart';
import 'package:swagatham/service/vender_service.dart';
import 'package:swagatham/util/theme.dart';
import 'package:swagatham/util/util.dart';

class Logincontroller extends GetxController {
  var obscurePassword = true.obs;
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();

  login() async {
    
    if (username.text.isEmpty && password.text.isEmpty) {
      getSankBar(
        title: "Error",
        message: "Login Credentials Required",
        position: SnackPosition.TOP,
        icon: Icon(LucideIcons.ban, color: AppColors.white),
      );

      return;
    } else {
      if (username.text.isEmpty) {
        getSankBar(
          title: "Error",
          message: "Username Required",
          position: SnackPosition.TOP,
          icon: Icon(LucideIcons.ban, color: AppColors.white),
        );
        return;
      }
       if (password.text.isEmpty) {
        getSankBar(
          title: "Error",
          message: "Password Required",
          position: SnackPosition.TOP,
          icon: Icon(LucideIcons.ban, color: AppColors.white),
        );
        return;
      }
    Get.toNamed(AppRoutes.homePage);

    }}

    //var dto = {"login_name": username.text, "password": password.text};

  //   dynamic _resp = await Get.find<VenderService>().login(dto);
  //   print(_resp);
  //   if (_resp["success"]) {
  //     await StorageManager.instance!.saveStringValue(
  //       StorageManager.accToken,
  //       _resp["Token"],
  //     );
  //     await StorageManager.instance!.saveStringValue(
  //       StorageManager.user,
  //       _resp['user']['username'],
  //     );
  //     await StorageManager.instance!.saveStringValue(
  //       StorageManager.role,
  //       _resp['role']['role'],
  //     );
  //     username.clear();
  //     password.clear();
  //     Get.offAndToNamed(AppRoutes.homePage);
  //   }
  //   else{
  //      getSankBar(
  //         title: "Error",
  //         message: _resp['message'],
  //         position: SnackPosition.TOP,
  //         icon: Icon(LucideIcons.ban, color: AppColors.white),
  //       );
  //   }
  

  changeObscure() {
    obscurePassword.value = !obscurePassword.value;
  }
}
