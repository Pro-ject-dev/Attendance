
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:swagatham/util/theme.dart';

getSankBar(
    {required String title,
    required String message,
    Duration duration = const Duration(seconds: 6),
    Function? onTap,
    SnackPosition? position,
    Color? backgroundColor,
    Icon icon = const Icon(Icons.done_all,color: AppColors.white)}) {
 
   Get.showSnackbar(GetSnackBar(
    title: title,
    message: message,
    icon: icon,
    duration: duration,
    snackPosition :position?? SnackPosition.BOTTOM,
    backgroundColor:backgroundColor?? AppColors.maroon,
    leftBarIndicatorColor: AppColors.white,
  
    
    onTap: (bar){
      onTap==null?(){}:onTap();
    },
  ));
}
