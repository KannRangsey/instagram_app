
import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/controller/addpostcontroller.dart';
import 'package:get/get.dart';


class Editview extends StatefulWidget {
  final String postId;
  final String text;

  const Editview({
    super.key,
    required this.postId,
    required this.text,
  });

  @override
  State<Editview> createState() => _EditviewState();
}

class _EditviewState extends State<Editview> {
  late TextEditingController captoncontroller;
  final Addpostcontroller controller = Get.put(Addpostcontroller());

  @override
  void initState() {
    super.initState();
    captoncontroller = TextEditingController(text: widget.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Post")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              controller: captoncontroller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Caption',
                hintText: 'Enter your caption',
                prefixIcon: Icon(Icons.edit),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => controller.pickImage(),
              icon: const Icon(Icons.photo),
              label: const Text("Pick Image"),
            ),
            const SizedBox(height: 20),
            Obx(() {
              if (controller.image.value != null) {
                return Image.file(
                  controller.image.value!,
                  height: 150,
                  fit: BoxFit.cover,
                );
              }
              return const Text('No image selected');
            }),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                controller.updatepost(
                  postId: widget.postId,
                  caption: captoncontroller.text,
                  media: controller.image.value, // nullable
                );
              },
              child: const Text('Update'),
            ),
          ],
        ),
      ),
    );
  }
}
