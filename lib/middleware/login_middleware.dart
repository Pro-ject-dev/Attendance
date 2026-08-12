
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swagatham/routes.dart';
import 'package:swagatham/sdtorage_manager.dart';

class LoginMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  @override
  RouteSettings? redirect(String? route) {
     if (StorageManager.instance!.getStringValue(
          StorageManager.accToken,
        ) !=
        null) {
    
        return RouteSettings(name: AppRoutes.homePage);
    
    }
    return null;
  }
}
