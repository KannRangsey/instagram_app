
import 'package:flutter_application_1/app/controller/login_controller.dart';
import 'package:flutter_application_1/app/controller/signup_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController());
    Get.lazyPut(() => Signupcontroller());
  }
  
}