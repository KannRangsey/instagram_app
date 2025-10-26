import 'package:flutter_application_1/app/api/api.dart';
import 'package:flutter_application_1/app/colors/color.dart';
import 'package:flutter_application_1/app/model/commentmodel.dart';
import 'package:get/get.dart';

class CommentController extends GetxController {
  var comments = <Comments>[].obs;
  var isLoading = false.obs;
  var errmessage = ''.obs;
  final apiprovider = Apiprovider();

  Future<void> getComments({required String post_id}) async {
    try {
      isLoading.value = true;
      final mycomments = await apiprovider.getComments(post_id: post_id);
      comments.value = mycomments.comments ?? [];
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errmessage.value = e.toString();
    }
  }

  Future<void> addcomment({
    required String post_id,
    required String text,
  }) async {
    try {
      errmessage.value = '';
      final success = await apiprovider.addcomment(
        post_id: post_id,
        text: text,
      );
      if (success) {
        // fetch new comments but safely update state
        await getComments(post_id: post_id);
      }
    } catch (e) {
      errmessage.value = e.toString();
    }
  }

  //update comment
  Future<void> updatecomment({
    required String comment_id,
    required String post_id,
    required String text,
  }) async {
    try {
      errmessage.value = '';
      final success = await apiprovider.updatecomment(
        commentId: comment_id,
        postId: post_id,
        text: text,
      );
      if (success) {
        // fetch new comments but safely update state
        await getComments(post_id: post_id);
      }
    } catch (e) {
      errmessage.value = e.toString();
    }
  }

  // delete comment
  Future<void> Deletecomment({
    required int comment_id,
    required String post_id,
  }) async {
    Get.defaultDialog(
      title: "Delete Comment",
      middleText: "Are you sure you want to delete this comment?",
      textCancel: "No",
      textConfirm: "Yes",
      confirmTextColor: primaryColor,
      onConfirm: () async {
        Get.back(); // close dialog
        try {
          final status = await apiprovider.deletecomment(
            commentId: comment_id.toString(),
            postId: post_id,
          );
          if (status == true) {
            getComments(post_id: post_id);
            // Get.snackbar('Success', 'Comment deleted successfully');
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
}
