
import 'package:flutter_application_1/app/controller/main_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class MainBuinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainController ());
   
  }
}