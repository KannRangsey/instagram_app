import 'package:flutter_application_1/app/api/api.dart';
import 'package:flutter_application_1/app/controller/postlistcontroller.dart';
import 'package:get/get.dart';

class Likecontroller extends GetxController {
  final Postlistcontroller postController = Get.find<Postlistcontroller>();

  Future<void> likeDislike({
    required String postId,
    required int postIndex,
  }) async {
    try {
      // Access the post
      final postItem = postController.posts.value.posts![postIndex];

      // Optimistic UI update
      final currentlyLiked = postItem.isliked ?? false;
      postItem.isliked = !currentlyLiked;
      postItem.likesCount = currentlyLiked
          ? (postItem.likesCount ?? 1) - 1
          : (postItem.likesCount ?? 0) + 1;

      postController.update(); // refresh UI immediately

      // Call API in background
      final status = await Apiprovider().likeDislike(postId: postId);

      if (!status) {
        // Revert if API fails
        postItem.isliked = currentlyLiked;
        postItem.likesCount = currentlyLiked
            ? (postItem.likesCount ?? 0) + 1
            : (postItem.likesCount ?? 1) - 1;
        postController.update();
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }
}
