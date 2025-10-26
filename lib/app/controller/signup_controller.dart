import 'dart:io';
import 'package:flutter_application_1/app/api/api.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class Signupcontroller extends GetxController {
  final apiprovider = Apiprovider();
  final _imagepicker = ImagePicker();
  File? image;
  void pickimage() async {
    final XFile = await _imagepicker.pickImage(source: ImageSource.gallery);
    try {
      if (XFile != null) {
        this.image = File(XFile.path);
        update();
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  void regestor({
    required String fullname,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      final response = await apiprovider.register(
        fullname: fullname,
        email: email,
        phone: phone,
        password: password,
        image: image,
      );
      if (response) {
        Get.snackbar('Success', 'Account created successfully');
        Get.toNamed('/login');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }
}
