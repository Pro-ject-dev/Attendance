import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:swagatham/pages/home_page/widget/bottom_sheet.dart';
import 'package:swagatham/util/theme.dart';
import '../controller/home_controller.dart';


class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        leadingWidth: 0,
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: AppColors.primaryGradient,
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset("assets/images/amrita_logo_white.png",fit: BoxFit.contain,height: 100.h,width:120.w)
            // Text(
            //   'Amrita Swagatham',
            //   style: TextStyle(
            //     color: AppColors.white,
            //     fontSize: 16.sp,
            //     fontWeight: FontWeight.w600,
            //     letterSpacing: 0.2,
            //   ),
            // ),
            // Text(
            //   'Registration Portal · 2026',
            //   style: TextStyle(
            //     color: AppColors.white.withOpacity(0.7),
            //     fontSize: 11.sp,
            //     fontWeight: FontWeight.w400,
            //   ),
            // ),
          ],
        ),
        actions: [
          GestureDetector(
            onTap: controller.logOut,
            child: Container(
              width: 36.w,
              height: 36.w,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: Colors.white.withOpacity(0.25),
                  width: 1,
                ),
              ),
              child: Icon(
                Icons.logout_rounded,
                color: AppColors.white,
                size: 18.sp,
              ),
            ),
          ),
          SizedBox(width: 12.w),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ── Hero ────────────────────────────────────────────────────
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/home_img.png',
                        height: 220.h,
                        width: 220.w,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: 20.h),
                      // Event tag pill
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 12.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: AppColors.maroon,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          'Attendance System',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.2,
                            color: AppColors.backgroundLight,
                          ),
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        'Welcome to Attendance System',
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1A1A1A),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'Scan student QR codes to quickly identify students and mark attendance. Fast, simple, and efficient.',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: const Color(0xFF888888),
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  SizedBox(height: 10.sp,),
              
                  // ── Divider ─────────────────────────────────────────────────
                  // Container(height: 0.5, color: const Color(0xFFEBEBEB)),
                  // SizedBox(height: 6.h),
              
               
                  
                  SizedBox(height: 14.h),
              
                  // ── Scan button (gradient) ────────────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 52.h,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                      child: ElevatedButton.icon(
                        onPressed: controller.scan,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                        ),
                        icon: Icon(Icons.qr_code_scanner_rounded, size: 20.sp,color: Colors.white,),
                        label: Text(
                          'Scan QR',
                          style: TextStyle(
                            fontSize: 15.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
              
                  // ── Instructions button (outlined) ────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 52.h,
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        //await controller.getInstruction();
                        if (controller.instruction.value != '') {
                          bottomSheet(IsIntruction: true);
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.backgroundLight,
                        side: BorderSide(color: AppColors.maroon, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                      ),
                      icon: Icon(Icons.info_outline_rounded, size: 20.sp,color: AppColors.maroon,),
                      label: Text(
                        'Read Instructions',
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: AppColors.maroon,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
//CircularProgressIndicator()
             Obx(()=>controller.isLodingData.value?Center(
               child: SizedBox(
                 height: 90.h,
                  width: 110.w,
                 child: Card(
                  color: Colors.white,
                  // height: 100.h,
                  // width: 100.w,
                  // decoration: BoxDecoration(color: Colors.white,boxShadow: [BoxShadow(color: Colors.grey,offset: Offset(1, 1))]),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        SizedBox(height: 20.sp,),
               
                      SizedBox(
                        
                        height: 20.h,
                        width: 22.w,
                        child: CircularProgressIndicator(color:AppColors.maroon,strokeWidth: 3,)),
                        SizedBox(height: 20.sp,),
                        Text("Please wait",style: TextStyle(fontWeight: FontWeight.w500),)
                    ],
                  )),
               ),
             ):SizedBox())
            ],
          ),
        ),
      ),
    );
  }
}