import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:swagatham/pages/home_page/view/qr_scanner_page.dart';
import 'package:swagatham/pages/home_page/widget/bottom_sheet.dart';
import 'package:swagatham/pages/home_page/widget/html_card.dart';
import 'package:swagatham/routes.dart';
import 'package:swagatham/sdtorage_manager.dart';
import 'package:swagatham/service/vender_service.dart';
import 'package:swagatham/util/helper.dart';
import 'package:swagatham/util/theme.dart';
import 'package:swagatham/util/util.dart';

class HomeController extends GetxController {
  HomeController();
  String? code;
  bool isScanQr = false;
  //var image = ''.obs;
  // var gateVerifyStatus = false.obs;
  // var docVerifyStatus = false.obs;
  // var hostalVerifyStatus = false.obs;
  var instruction = """<style>
  :root {
    --primary-color: #6d0f2b;
    --primary-hover: #520b20;
    --text-main: #2d3748;
    --text-muted: #718096;
    --bg-card: #ffffff;
    --bg-gradient: linear-gradient(135deg, #fbeef1 0%, #f7fafc 100%);
    --radius-lg: 16px;
    --radius-md: 12px;
    --radius-sm: 8px;
    --shadow-sm: 0 2px 4px rgba(0, 0, 0, 0.04);
    --shadow-md: 0 10px 25px -5px rgba(109, 15, 43, 0.1), 0 8px 10px -6px rgba(0, 0, 0, 0.05);
    --transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
  }

  .attendance-card {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
    max-width: 440px;
    margin: 40px auto;
    padding: 36px 32px;
    text-align: center;
    background: var(--bg-card);
    border-radius: var(--radius-lg);
    box-shadow: var(--shadow-md);
    border: 1px solid rgba(109, 15, 43, 0.05);
    transition: var(--transition);
  }

  .attendance-card:hover {
    transform: translateY(-2px);
    box-shadow: 0 20px 30px -5px rgba(109, 15, 43, 0.15), 0 10px 12px -6px rgba(0, 0, 0, 0.05);
  }

  .attendance-card h2 {
    margin: 0 0 8px;
    font-size: 24px;
    font-weight: 700;
    color: var(--primary-color);
    letter-spacing: -0.5px;
  }

  .attendance-subtitle {
    margin: 0 0 28px;
    font-size: 14px;
    color: var(--text-muted);
  }

  /* Dedicated Scanning Area Container */
  .scanner-viewport {
    position: relative;
    margin-bottom: 24px;
    padding: 40px 20px;
    background: var(--bg-gradient);
    border: 2px dashed rgba(109, 15, 43, 0.2);
    border-radius: var(--radius-md);
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 16px;
    transition: var(--transition);
  }

  .scanner-viewport::before {
    content: '';
    position: absolute;
    inset: 12px;
    border: 2px solid transparent;
    /* Simulated camera corner framing anchors */
    border-top-color: var(--primary-color);
    border-left-color: var(--primary-color);
    width: 24px;
    height: 24px;
    top: 16px;
    left: 16px;
  }

  .scanner-viewport::after {
    content: '';
    position: absolute;
    border: 2px solid transparent;
    border-bottom-color: var(--primary-color);
    border-right-color: var(--primary-color);
    width: 24px;
    height: 24px;
    bottom: 16px;
    right: 16px;
  }

  /* Animated horizontal laser scanning indicator line */
  .scanner-laser {
    position: absolute;
    left: 10%;
    right: 10%;
    top: 50%;
    height: 2px;
    background: linear-gradient(90deg, transparent, var(--primary-color), transparent);
    box-shadow: 0 0 8px var(--primary-color);
    animation: scanAnimation 2s linear infinite;
    pointer-events: none;
  }

  @keyframes scanAnimation {
    0% { top: 20%; opacity: 0; }
    10% { opacity: 1; }
    90% { opacity: 1; }
    100% { top: 80%; opacity: 0; }
  }

  .qr-icon {
    font-size: 40px;
    opacity: 0.85;
    color: var(--primary-color);
  }

  .student-info p {
    margin: 0;
    color: var(--text-main);
    font-size: 15px;
    font-weight: 500;
    line-height: 1.5;
  }

  /* Badge indicator pill element styling adjustments */
  .attendance-status {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    margin: 0;
    padding: 10px 18px;
    font-size: 13px;
    font-weight: 600;
    color: var(--primary-color);
    background: rgba(109, 15, 43, 0.06);
    border-radius: 100px;
    border: 1px solid rgba(109, 15, 43, 0.1);
  }

  .status-dot {
    width: 6px;
    height: 6px;
    background-color: var(--primary-color);
    border-radius: 50%;
    display: inline-block;
  }
</style>

<div class="attendance-card">
  <h2>Student Attendance</h2>
  <p class="attendance-subtitle">Portal Management System</p>

  <!-- Interactive scanner UI module wrapping the target interactive content box -->
  <div class="scanner-viewport">
    <div class="scanner-laser"></div>
    <div class="qr-icon">📷</div>
    <div id="student-info" class="student-info">
      <p>Scan the student's QR code</p>
    </div>
  </div>

  <p class="attendance-status">
    <span class="status-dot"></span>
    Auto-marking active after a successful scan
  </p>
</div>


""".obs;
  var gateStatus = '';
  var hostelStatus = '';
  var documentStatus = '';

  var isLodingData = false.obs;

  // @override
  // void onInit() {
  //   super.onInit();

  // }

  // getInstruction() async {
  //   dynamic _resp = await Get.find<VenderService>().getInstruction();
  //   if (_resp["success"]) {
  //     instruction.value = _resp["instructions"]["html"];
  //   } else {}
  // }

  scan() async {
    isScanQr = true;
    update();

    final result = await Get.to(() => const QRScannerPage());
    code = result;
    print("${result.toString()}--------------> can ...");
    if (code != null && code != '-1') {
      await scanCode(code!);
    }

    isScanQr = false;
    update();
  }

  scanCode(String code) async {
    print("${code.toString()}--------------> can ...");
    var dto = {"roll_number": code,"event_name":"Gokulashtami","scanned_by":await StorageManager.instance!.getStringValue(StorageManager.user)};
    try{
    isLodingData.value= true;
    dynamic _resp = await Get.find<VenderService>().markAttendance(dto);
    if (_resp["message"]!=null && _resp["message"]["success"]) {
       isLodingData.value = false;
       _showSuccessDialog();
        return;
    } else {
      getSankBar(
        title: "Error",
        message: _resp['error'].toString(),
        backgroundColor: Colors.red,
        position: SnackPosition.TOP,
        icon: Icon(LucideIcons.ban, color: AppColors.white),
      );
    }
    }
catch(e){
      getSankBar(
        title: "Error",
        message: '$e',
        position: SnackPosition.TOP,
        icon: Icon(LucideIcons.ban, color: AppColors.white),
      );
    }
    finally{
      isLodingData.value = false;
    }
  }



 

  logOut() async {
    bool result = await showConfirmDialog(
      title: "Log Out",
      message: "Are you sure you want logout?",
      confirmText: "Ok",
    );

    if (result) {
      await StorageManager.instance!.saveStringValue(
        StorageManager.user,
        "",
      );
      await StorageManager.instance!.saveStringValue(StorageManager.role, "");

      getSankBar(
        title: "Logout",
        message: "Logout Successfully",
        backgroundColor: Colors.green,
        position: SnackPosition.TOP,
        icon: Icon(LucideIcons.ban, color: AppColors.white),
      );
      Future.delayed(Duration(seconds: 1), () {
        Get.offAndToNamed(AppRoutes.initial);
      });
    }
  }

  void _showSuccessDialog() {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Container(
          padding: EdgeInsets.fromLTRB(24.w, 32.h, 24.w, 20.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon ring
              Container(
                width: 88.w,
                height: 88.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.maroon.withOpacity(0.08),
                  border: Border.all(color: AppColors.maroon, width: 2.5),
                ),
                child: Icon(
                  Icons.check_rounded,
                  color: AppColors.maroon,
                  size: 36.sp,
                ),
              ),
              SizedBox(height: 20.h),

              Text(
               "Attendance Marked",
                //type=="IN"?"Checked Out Successfully":type=="OUT"?"Checked IN Successfully":type=="null"?"Checked IN Successfully":type.toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1A1A1A),
                  height: 1.25,
                ),
              ),
              SizedBox(height: 8.h),

              // Primary button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                    return scan();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.maroon,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    elevation: 0,
                    textStyle: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                  child: const Text("Scan again"),
                ),
              ),

              // Ghost close button
              TextButton(
                onPressed: () => Get.back(),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.grey.shade500,
                ),
                child: Text("Close", style: TextStyle(fontSize: 13.sp)),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }
}
