import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/app/controller/comment_controller.dart';

class Editcomment extends StatelessWidget {
  Editcomment({super.key, required this.comment_id, required this.post_id, required this.text});

  final controller = Get.put(CommentController());
  final String comment_id;
  final String post_id;
  final String text;
  final TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(
            controller: textEditingController,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Caption',
              hintText: 'Enter your caption',
              prefixIcon: Icon(Icons.edit),
            ),
          ),
          TextButton(
            onPressed: () {
              controller.updatecomment(
                comment_id: comment_id,
                post_id: post_id,
                text: textEditingController.text,
              );
              Get.back();
            },
            child: const Text("edit"),
          ),
        ],
      ),
    );
  }
}
