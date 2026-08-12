import 'package:get/get.dart';
import 'package:swagatham/pages/home_page/controller/home_controller.dart';
import 'package:swagatham/service/vender_service.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController( ));

    // Get.find<HomeController>().getInstruction();
  }
}
