import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:swagatham/sdtorage_manager.dart';
import 'package:swagatham/util/theme.dart';

int? getRollIndex()
{
  switch (    StorageManager.instance!.getStringValue(
        StorageManager.role,))
        {
          case 'Gate':
          return 1;
          case 'Teacher':
          return 2;
          case 'Warden':
          return 3;
          case 'Support':
          return 4;
          default:
          return  null;

        }

}

String getTitle()
{
  switch (    StorageManager.instance!.getStringValue(
        StorageManager.role,))
        {
          case 'Gate':
          return "Gate Info";
          case 'Warden':
          return 'Hostel Info';
          case 'Teacher':
          return 'Document Info';
          case 'Support':
          return 'Support Info';  
          default:
          return  '';

        }

}
String verifiyButtonText({bool? gateVerifeid,bool? hostelVerified, bool? docVerified })
{
  switch (    StorageManager.instance!.getStringValue(
        StorageManager.role,))
        {
          case 'Gate':
          return  gateVerifeid!? "Check Out": "Check In";
          case 'Warden':
          return hostelVerified!? 'Verify':'Verified';
          case 'Teacher':
          return docVerified!? 'Verify':'Verified';
          // case 'Support':
          // return 'Support Info';
          default:
          return  '';

        }

}
Future<bool> showConfirmDialog({
  required String title,
  required String message,
  String confirmText = "Yes",
  String cancelText = "Cancel",
}) async {
  bool confirmed = false;

  await Get.dialog(
    Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24.r),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 20.0,
              offset: const Offset(0.0, 10.0),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              title,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                color: AppColors.textMuted,
                height: 1.4,
              ),
            ),
            SizedBox(height: 28.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      confirmed = false;
                      Get.back();
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14.r),
                        side: BorderSide(color: AppColors.borderLight, width: 1.5),
                      ),
                    ),
                    child: Text(
                      cancelText,
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: AppColors.textDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14.r),
                      gradient: AppColors.primaryGradient,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.maroon.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: TextButton(
                      onPressed: () {
                        confirmed = true;
                        Get.back();
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                      ),
                      child: Text(
                        confirmText,
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );

  return confirmed;
}