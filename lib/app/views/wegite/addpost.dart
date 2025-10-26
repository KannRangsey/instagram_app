import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/controller/addpostcontroller.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class Addpost extends StatelessWidget {
  Addpost({Key? key}) : super(key: key);

  final controller = Get.put(Addpostcontroller());
  final captoncontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.close, size: 30),
        ),
        actions: [
          Text("New Post", style: GoogleFonts.aBeeZee(fontSize: 20)),
          const SizedBox(width: 120),
          TextButton(
            onPressed: () {
              if (controller.image.value != null) {
                controller.addpost(
                  caption: captoncontroller.text,
                  media: controller.image.value!, // ✅ pass the File
                );
              } else {
                Get.snackbar("Error", "Please select an image first");
              }
            },
            child: Text("Next", style: GoogleFonts.aBeeZee(fontSize: 20)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            TextFormField(
              controller: captoncontroller,
              decoration: const InputDecoration(
                labelText: 'Caption',
                border: InputBorder.none,
                filled: false,
                hintText: 'Enter your caption',
                hintStyle: TextStyle(color: Colors.grey),
                focusedBorder: InputBorder.none,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey, width: 1.0),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ✅ Reactive image preview
            Obx(() {
              if (controller.image.value != null) {
                return Image.file(
                  controller.image.value!,
                  height: 250,
                  fit: BoxFit.cover,
                );
              } else {
                return const Text("No image selected");
              }
            }),

            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => controller.pickImage(),
              icon: const Icon(Icons.photo),
              label: const Text("Pick Image"),
            ),
          ],
        ),
      ),
    );
  }
}
