import 'package:flutter_application_1/app/api/api.dart';
import 'package:get/get.dart';
class PostController extends GetxController {
  final apiprovider = Apiprovider();
  var postcount = 0.obs;

  Future<void> fetchPostCount() async {
    try {
      final count = await apiprovider.countpost(); // must return int
      postcount.value = count;
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch post count: $e");
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchPostCount();
  }
}
