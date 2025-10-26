import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/route_manager.dart';
import 'package:get_storage/get_storage.dart';

class MainController extends GetxController {
  final box=GetStorage();

  void logout(){
    box.remove('token');
    Get.offAllNamed('/login');
  }
}