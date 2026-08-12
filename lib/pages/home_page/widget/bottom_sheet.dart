import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'html_card.dart';

bottomSheet({bool IsIntruction = false}) {
  Get.bottomSheet(
    SizedBox(
      height:
          MediaQuery.sizeOf(Get.context!).height * 0.65,
      child: HtmlCard(isInstruction: IsIntruction),
    ),
    backgroundColor: Colors.white,
    elevation: 10,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
    ),
    isDismissible: false, // Prevents closing when tapping outside
    enableDrag: true,
    isScrollControlled: true, // Prevents closing by dragging down
  );
}
