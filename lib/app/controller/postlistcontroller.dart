import 'package:flutter_application_1/app/api/api.dart';
import 'package:flutter_application_1/app/colors/color.dart';
import 'package:flutter_application_1/app/model/mypostsmodel.dart';
import 'package:flutter_application_1/app/model/postlistmodel.dart';
import 'package:get/get.dart';

class Postlistcontroller extends GetxController {
  final apiprovider = Apiprovider();

  var isloading = false.obs;
  var posts = PostListmodel().obs; // ✅ reactive
  var postme = <myposts>[].obs; // ✅ reactive list

  void setLoading(bool state) {
    isloading.value = state;
  }

  Future<void> getpostlist() async {
    try {
      setLoading(true);
      final postdata = await apiprovider.getallposts();
      posts.value = postdata;
      setLoading(false);
    } catch (e) {
      setLoading(false);
      Get.snackbar('Error', e.toString());
    }
  }

  // //getmypost
  Future<void> getmypost() async {
    try {
      setLoading(true);
      final getmepost = await apiprovider.getMyPosts(); // returns List<myposts>
      postme.value = getmepost; // ✅ assign the list
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      setLoading(false);
    }
  }

  Future<void> deletepost({required String postId}) async {
    Get.defaultDialog(
      title: "Delete Post",
      middleText: "Are you sure you want to delete this post?",
      textCancel: "No",
      textConfirm: "Yes",
      confirmTextColor: primaryColor,
      onConfirm: () async {
        Get.back(); // close dialog
        try {
          final status = await apiprovider.deletepost(postId: postId);
          if (status == true) {
            getpostlist();
            Get.snackbar('Success', 'Post deleted successfully');
          }
        } catch (e) {
          Get.snackbar('Error', e.toString());
        }
      },
      onCancel: () {
        Get.back(); // close dialog if user presses "No"
      },
    );
  }

  @override
  void onInit() {
    getpostlist();
    super.onInit();
  }
}
