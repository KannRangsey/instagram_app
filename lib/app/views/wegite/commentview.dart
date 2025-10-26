import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/controller/comment_controller.dart';
import 'package:flutter_application_1/app/views/wegite/editcomment.dart';
import 'package:get/get.dart';
import 'package:timeago/timeago.dart' as timeago;

// ignore: must_be_immutable
class Commentview extends StatelessWidget {
  final String postId; // receive the postId

  Commentview({super.key, required this.postId});

  final CommentController mycomment = Get.put(CommentController());
  final besturl = "http://192.168.1.218:8000";

  @override
  Widget build(BuildContext context) {
    // Load comments for this post
    mycomment.getComments(post_id: postId);

    return Scaffold(
      body: Obx(() {
        if (mycomment.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (mycomment.errmessage.value.isNotEmpty) {
          return Center(child: Text("Error: ${mycomment.errmessage.value}"));
        }

        if (mycomment.comments.isEmpty) {
          return const Center(child: Text("No comments"));
        }

        return ListView.builder(
          shrinkWrap: true,
          itemCount: mycomment.comments.length,
          itemBuilder: (context, index) {
            final comment = mycomment.comments[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundImage: comment.user?.profile != null
                        ? NetworkImage("$besturl${comment.user!.profile}")
                        : const NetworkImage("https://i.pravatar.cc/150"),
                  ),
                  title: Text(comment.user?.fullName ?? "Unknown User"),
                  subtitle: Text(comment.text ?? ""),
                  trailing: PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert),
                    onSelected: (value) {
                      if (value == "edit") {
                        // Show popup dialog
                        showBottomSheet(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),

                              content: Editcomment(
                                comment_id: comment.commentId!.toString(),
                                post_id: postId,
                                text: comment.text!,
                              ),
                            );
                          },
                        );
                      } else if (value == "delete") {
                        mycomment.Deletecomment(
                          comment_id: comment.commentId!,
                          post_id: postId,
                        );
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(value: "edit", child: Text("Edit")),
                      const PopupMenuItem(
                        value: "delete",
                        child: Text("Delete"),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 88.0),
                  child: Row(
                    children: [
                      const Text(
                        "Like",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(width: 15),
                      const Text(
                        "Reply",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(width: 15),
                      Text(
                        timeago.format(DateTime.parse(comment.createdAt!)),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      }),
    );
  }
}
