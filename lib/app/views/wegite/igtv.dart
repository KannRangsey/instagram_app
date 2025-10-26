import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/controller/postlistcontroller.dart';
import 'package:get/get.dart';

class Igtv extends StatelessWidget {
  final String? userId;
  Igtv({Key? key, this.userId}) : super(key: key);
  final String baseUrl = 'http://192.168.1.218:8000';
  final Postlistcontroller postController = Get.put(Postlistcontroller());

  @override
  Widget build(BuildContext context) {
    postController.getmypost();
    return Scaffold(
      body: Obx(() {
        if (postController.isloading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        // ignore: invalid_use_of_protected_member
        if (postController.posts.value.posts == null ||
            postController.posts.value.posts!.isEmpty) {
          return const Center(child: Text("No posts"));
        }
        // ignore: invalid_use_of_protected_member
        final data = postController.posts.value.posts!;
        return GridView.builder(
          itemCount: data.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 3,
            crossAxisSpacing: 5,
            mainAxisExtent: 200,
          ),
          itemBuilder: (context, index) {
            return Container(
              decoration: const BoxDecoration(color: Colors.grey),
              child: Center(
                child: Image.network(
                  "$baseUrl${data[index].media}", // ✅ display user's own posts
                  fit: BoxFit.cover,
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
