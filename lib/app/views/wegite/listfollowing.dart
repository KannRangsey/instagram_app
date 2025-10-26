import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/controller/followingcontroller.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';

class Listfollowing extends StatelessWidget {
  Listfollowing({super.key});
  final FollowingController controller = Get.put(FollowingController());
  final besturl = "http://192.168.1.218:8000";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        } else if (controller.followingList.isEmpty) {
          return const Center(child: Text("No following found"));
        }

        return ListView.builder(
          itemCount: controller.followingList.length,
          itemBuilder: (context, index) {
            final user = controller.followingList[index].following;
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: user?.profile != null
                    ? NetworkImage("$besturl${user!.profile}")
                    : null,
                child: user?.profile == null ? const Icon(Icons.person) : null,
              ),
              title: Text(user?.fullName ?? "Unknown User"),
              subtitle: Text(user?.bio ?? "No bio available"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton(onPressed: () {}, child: const Text("Message")),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.more_horiz),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
