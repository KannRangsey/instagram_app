import 'package:get/get.dart';
class FllowerorunflloweController extends GetxController {
  var isLoading = false.obs;
  var isFollowed = false.obs;
  
  Future<void> followerorunfollower(String userId) async {
    isLoading.value = true;
    try {
      // Simulate a network request or any async operation
      await Future.delayed(const Duration(seconds: 1));
      // Toggle the follow status
      isFollowed.value = !isFollowed.value;
    } catch (e) {
      // Handle any errors here
      print("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}