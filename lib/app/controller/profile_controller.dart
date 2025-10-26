import 'package:flutter_application_1/app/api/api.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends GetxController {
  final apiprovider = Apiprovider();
  // reactive variables
  var fullname = "".obs;
  var email = "".obs;
  var phone = "".obs;
  var bio = "".obs;
  var profile = "".obs; // URL or path to profile picture

  final ImagePicker _imagePicker = ImagePicker();
  Future<void> pickImage() async {
    final pickedImage = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      profile.value = pickedImage.path;
    }
  }

  // fetch user profile
  Future<void> me() async {
    final user = await apiprovider.getprofile();
    fullname.value = user.fullName ?? "";
    email.value = user.email ?? "";
    phone.value = user.phone ?? "";
    bio.value = user.bio ?? "";
    profile.value = user.profile ?? "";
    }

  @override
  void onInit() {
    super.onInit();
    me();
  }
}
