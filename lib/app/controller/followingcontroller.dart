import 'package:flutter_application_1/app/api/api.dart';
import 'package:flutter_application_1/app/model/followingmodel.dart';
import 'package:get/get.dart';

class FollowingController extends GetxController {
  final apiprovider = Apiprovider();

  // Reactive variables
  var followingCount = 0.obs;
  var isLoading = false.obs;
  var followingList = <Followings>[].obs;

  // Fetch following count
  Future<void> fetchFollowingCount() async {
    try {
      final count = await apiprovider.countfollowing(); // must return int
      followingCount.value = count;
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch following count: $e");
    }
  }
  // Fetch following list
  Future<void> fetchFollowingList() async {
    try {
      isLoading.value = true;

      final list = await apiprovider.getlistfollowing();

      followingList.assignAll(list);
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch following list: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // Refresh both count and list
  Future<void> refreshData() async {
    await fetchFollowingCount();
    await fetchFollowingList();
  }

  @override
  void onInit() {
    super.onInit();
    refreshData();
  }
}
