import 'package:flutter_application_1/app/api/api.dart';
import 'package:flutter_application_1/app/model/usermodel.dart';
import 'package:get/get.dart';

class UsersListController extends GetxController {
  final apiprovider = Apiprovider();

  var users = <UserModel>[].obs; // ✅ reactive list

  Future<void> fetchUsers() async {
    try {
      if (users.isEmpty) {
        final fetchedUsers = await apiprovider.getAllUsers();
        users.assignAll(fetchedUsers); // ✅ assign to RxList
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }
}
