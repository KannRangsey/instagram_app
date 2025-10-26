import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/controller/profile_controller.dart';
import 'package:flutter_application_1/app/views/wegite/listfollower.dart';
import 'package:flutter_application_1/app/views/wegite/listfollowing.dart';
import 'package:get/get.dart';

class Listfollow extends StatefulWidget {
  const Listfollow({super.key});

  @override
  State<Listfollow> createState() => _ListfollowState();
}

class _ListfollowState extends State<Listfollow> {
  final List<String> names = const ['Followers', 'Following', 'Subscriptions'];

  final List<Widget> pages = [
    Center(child: Listfollower()),
    Center(child: Listfollowing()),
    Center(child: Text("Alice Johnson")),
  ];

  int selectIndex = 0;
  final ProfileController _controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("${_controller.fullname.value}")),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: names.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectIndex = index;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 8,
                    ),
                    child: Text(
                      names[index],
                      style: TextStyle(
                        fontSize: 18,
                        color: selectIndex == index
                            ? Colors.blue
                            : Colors.black,
                        fontWeight: selectIndex == index
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: TextFormField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),
          Expanded(flex: 15, child: pages[selectIndex]),
        ],
      ),
    );
  }
}
