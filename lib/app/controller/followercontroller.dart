import 'package:flutter_application_1/app/api/api.dart';
import 'package:flutter_application_1/app/model/followerlist.dart';
import 'package:get/get.dart';

class Followercontroller extends GetxController {
  final apiprovider = Apiprovider();
  var followerCount = 0.obs;
  var isLoading = false.obs;
  var followerList = <Followers>[].obs;
  //list followers
  Future<void> fetchFollowerList() async {
    try {
      isLoading.value = true;

      final list = await apiprovider.getlistfollowing();

      followerList.assignAll(list as Iterable<Followers>);
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch following list: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // Fetch count from API
  Future<void> fetchCountfollowers() async {
    try {
      final count = await apiprovider.countfollowers();
      followerCount.value = count;
    } catch (e) {
      print("Error fetching follower count: $e");
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchCountfollowers();
    fetchFollowerList();
  }
}
