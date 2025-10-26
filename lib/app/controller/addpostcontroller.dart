import 'dart:io';
import 'package:flutter_application_1/app/api/api.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class Addpostcontroller extends GetxController {
  final apiprovider = Apiprovider();
  final _imagepicker = ImagePicker();
  var image = Rx<File?>(null);

  /// pick image from gallery
  Future<void> pickImage() async {
    try {
      final pickedFile = await _imagepicker.pickImage(
        source: ImageSource.gallery,
      );
      if (pickedFile != null) {
        image.value = File(pickedFile.path);
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  /// add post with caption + photo file
  Future<void> addpost({required String caption, required File media}) async {
    try {
      final status = await apiprovider.addpost(caption: caption, media: media);
      if (status == true) {
        Get.back(result: true);
        Get.snackbar('Success', 'Post added successfully');
        update();
      } else {
        Get.snackbar('Error', 'Post failed to add');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> updatepost({
    required String postId,
    required String caption,
    File? media, // optional
  }) async {
    try {
      final status = await apiprovider.updatepost(
        postId: postId,
        caption: caption,
        media: media, // pass if API supports
      );
      if (status == true) {
        Get.back(result: true);
        Get.snackbar('Success', 'Post updated successfully');
        update();
      } else {
        Get.snackbar('Error', 'Post failed to update');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }
}
