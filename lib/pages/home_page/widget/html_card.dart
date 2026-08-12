import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:webview_flutter/webview_flutter.dart'; // 1. Import WebView
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:swagatham/pages/home_page/controller/home_controller.dart';
import 'package:swagatham/util/helper.dart';
import 'package:swagatham/util/theme.dart';
import 'package:swagatham/util/util.dart';

// 2. Change to StatefulWidget to handle the WebView Controller
class HtmlCard extends StatefulWidget {
  final bool isInstruction;

  const HtmlCard({super.key, required this.isInstruction});

  @override
  State<HtmlCard> createState() => _HtmlCardState();
}

class _HtmlCardState extends State<HtmlCard> {
  late final WebViewController _webViewController;

  // 3. Keep access to your HomeController
  final HomeController controller = Get.find<HomeController>();

  @override
  void initState() {
    super.initState();
    // 4. Initialize the WebView and load your raw HTML string
    String rawHtml =  controller.instruction.value;
        



    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..loadHtmlString(rawHtml);
    // _webViewController.enableZoom(false);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: Scaffold(
          appBar: AppBar(
            leadingWidth: 0,
            automaticallyImplyLeading: false,
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              "Instructions" ,
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            actions: [
              Center(child: IconButton(onPressed: (){
                Get.back();
              }, icon:Icon(Icons.close,color: Colors.white,size:20.h,)))
            ],
          ),

          // 5. Replace SingleChildScrollView & flutter_html with the WebViewWidget
          body: WebViewWidget(
            controller: _webViewController,
            gestureRecognizers: {
              Factory<VerticalDragGestureRecognizer>(
                () => VerticalDragGestureRecognizer(),
              ),
              Factory<HorizontalDragGestureRecognizer>(
                () => HorizontalDragGestureRecognizer(),
              ),
            },
          ),

        
        ),
      ),
    );
  }
}
