import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/controller/comment_controller.dart';
import 'package:flutter_application_1/app/controller/fllowerorunfllowe_controller.dart';
import 'package:flutter_application_1/app/controller/likecontroller.dart';
import 'package:flutter_application_1/app/controller/postlistcontroller.dart';
import 'package:flutter_application_1/app/controller/profile_controller.dart';
import 'package:flutter_application_1/app/views/wegite/commentview.dart';
import 'package:flutter_application_1/app/views/wegite/editview.dart';
import 'package:get/get.dart';
import 'package:timeago/timeago.dart' as timeago;

class Post extends StatefulWidget {
  final String postId;
  final String text;
  const Post({super.key, required this.postId, required this.text});

  @override
  State<Post> createState() => _PostState();
}

class _PostState extends State<Post> {
  final String besturl = "http://192.168.1.218:8000";
  final Postlistcontroller postController = Get.put(Postlistcontroller());
  final Likecontroller likeController = Get.put(Likecontroller());
  CommentController mycomment = Get.put(CommentController());
  final ProfileController profileController = Get.put(ProfileController());
  final FllowerorunflloweController followController = Get.put(
    FllowerorunflloweController(),
  );

  @override
  void initState() {
    super.initState();
    postController.getpostlist();
    likeController.onInit();
    mycomment.getComments(post_id: widget.postId);
    profileController.onInit();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 600,
      child: Obx(() {
        if (postController.isloading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (postController.posts.value.posts == null ||
            postController.posts.value.posts!.isEmpty) {
          return const Center(child: Text("No posts found"));
        }

        return ListView.builder(
          itemCount: postController.posts.value.posts!.length,
          itemBuilder: (context, index) {
            final post = postController.posts.value.posts![index];
            final user = post.user;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- User Info ---
                ListTile(
                  leading: CircleAvatar(
                    radius: 30,
                    backgroundImage: user != null
                        ? NetworkImage("$besturl${user.profile}")
                        : const NetworkImage("https://i.pravatar.cc/300"),
                  ),
                  title: Text(user?.fullName ?? "Unknown User"),
                  subtitle: Text("Location $index"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Obx(
                        () => TextButton(
                          onPressed: () {
                            followController.followerorunfollower(
                              user?.id.toString() ?? '',
                            );
                          },
                          child: followController.isLoading.value
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  followController.isFollowed.value
                                      ? "Unfollow"
                                      : "Follow",
                                  style: const TextStyle(color: Colors.blue),
                                ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.more_horiz),
                        onPressed: () {
                          showModalBottomSheet(
                            sheetAnimationStyle: AnimationStyle(
                              duration: const Duration(seconds: 1),
                              reverseDuration: const Duration(seconds: 1),
                            ),
                            context: context,
                            builder: (context) {
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ListTile(
                                    leading: const Icon(Icons.edit),
                                    title: const Text('Edit'),
                                    onTap: () {
                                      showBottomSheet(
                                        context: context,
                                        builder: (context) {
                                          return Editview(
                                            postId: post.postId.toString(),
                                            text: post.caption.toString(),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                  ListTile(
                                    leading: const Icon(Icons.report),
                                    title: const Text('Report'),
                                    onTap: () {
                                      postController.deletepost(
                                        postId: post.postId.toString(),
                                      );
                                    },
                                  ),
                                  ListTile(
                                    leading: const Icon(Icons.delete),
                                    title: const Text('Delete'),
                                    onTap: () {
                                      postController.deletepost(
                                        postId: post.postId.toString(),
                                      );
                                    },
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),

                // --- Post Image ---
                Image.network(
                  "$besturl${post.media ?? ''}",
                  height: 400,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Center(child: Icon(Icons.error, color: Colors.red)),
                ),
                // --- Action Buttons ---
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        post.isliked ?? false
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: post.isliked ?? false ? Colors.red : null,
                      ),
                      onPressed: () {
                        likeController.likeDislike(
                          postId: post.postId.toString(),
                          postIndex: index,
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.comment),
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                          ),
                          builder: (context) {
                            final TextEditingController textController =
                                TextEditingController();
                            return Padding(
                              padding: MediaQuery.of(context).viewInsets,
                              child: SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.6,
                                child: Column(
                                  children: [
                                    const SizedBox(height: 10),
                                    const Text(
                                      "Comments",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const Divider(),
                                    // --- Comments list ---
                                    Expanded(
                                      child: Commentview(
                                        postId: post.postId.toString(),
                                      ),
                                    ),
                                    // --- Input field ---
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 25,
                                            backgroundImage: NetworkImage(
                                              "$besturl${profileController.profile.value}",
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: TextField(
                                              controller: textController,
                                              decoration: const InputDecoration(
                                                hintText: "Write a comment...",
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                        Radius.circular(20),
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.send),
                                            onPressed: () async {
                                              if (textController
                                                  .text
                                                  .isNotEmpty) {
                                                await mycomment.addcomment(
                                                  post_id: post.postId
                                                      .toString(),
                                                  text: textController.text,
                                                );
                                                // No direct getComments call here
                                                textController.clear();
                                              } else {
                                                Get.snackbar(
                                                  "Error",
                                                  "Please enter a comment",
                                                  backgroundColor: Colors.red,
                                                  colorText: Colors.white,
                                                );
                                              }
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                    IconButton(icon: const Icon(Icons.share), onPressed: () {}),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.bookmark_border),
                      onPressed: () {},
                    ),
                  ],
                ),

                // --- Post Details ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${post.likesCount ?? 0} likes",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      // Text("${post.comments ?? 0} comments"),
                      const SizedBox(height: 4),
                      Text(post.caption ?? "No caption"),
                      const SizedBox(height: 4),
                      if (post.createdAt != null)
                        Text(timeago.format(DateTime.parse(post.createdAt!))),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ],
            );
          },
        );
      }),
    );
  }
}
