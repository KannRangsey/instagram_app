import 'package:flutter_application_1/app/api/api.dart';
import 'package:flutter_application_1/app/colors/color.dart';
import 'package:flutter_application_1/app/views/wegite/mainpage.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  final box = GetStorage();
  final apiprovider = Apiprovider();
  void Login({required email, required password}) async {
    try {
      final response = await apiprovider.login(
        email: email,
        password: password,
      );
      if (response.token != null) {
        box.write("token", response.token);
        Get.snackbar(
          "Success",
          "Login successfully",
          snackbarStatus: (status) {
            if (status == SnackbarStatus.CLOSED) {
              Get.off(() => MainPage());
            }
          },
        );
      } else {
        Get.snackbar("Error", "Token not found in response");
      }
    } catch (e) {
      Get.snackbar('message', "No account found", backgroundColor: infoColor);
    }
  }
}
