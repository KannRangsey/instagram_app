import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/colors/color.dart';
import 'package:flutter_application_1/app/controller/followercontroller.dart';
import 'package:flutter_application_1/app/controller/followingcontroller.dart';
import 'package:flutter_application_1/app/controller/main_controller.dart';
import 'package:flutter_application_1/app/controller/countpostcontroller.dart';
import 'package:flutter_application_1/app/controller/profile_controller.dart';
import 'package:flutter_application_1/app/switch/mode.dart';
import 'package:flutter_application_1/app/views/wegite/Reela.dart';
import 'package:flutter_application_1/app/views/wegite/editprofile.dart';
import 'package:flutter_application_1/app/views/wegite/gird.dart';
import 'package:flutter_application_1/app/views/wegite/listfollow.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final List<Widget> page = [
    Center(child: Grid()),
    Center(child: Reela()),
    Center(child: Text("Tagged View", style: TextStyle(fontSize: 24))),
  ];

  int selectindex = 0;
  final ProfileController _controller = Get.put(ProfileController());
  final controlller = Get.put(MainController());
  final FollowingController _followingcontroller = Get.put(
    FollowingController(),
  );
  final followerController = Get.put(Followercontroller());
  final PostController _postcontroller = Get.put(PostController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Profile',
                  style: GoogleFonts.aBeeZee(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.arrow_drop_down, size: 30),
                  onPressed: () => Navigator.pop(context),
                ),
                Spacer(),
                IconButton(
                  icon: Icon(Icons.add_box_outlined, size: 30),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true, // allows full height
                      backgroundColor: Colors.white,
                      builder: (context) {
                        return Container(
                          height: MediaQuery.of(context).size.height * 0.7,
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // drag indicator bar
                              Center(
                                child: Container(
                                  width: 60,
                                  height: 6,
                                  margin: const EdgeInsets.only(bottom: 20),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[400],
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),

                              Expanded(
                                child: ListView(
                                  children: [
                                    Center(
                                      child: Text(
                                        "Create",
                                        style: GoogleFonts.aBeeZee(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.tv),
                                      title: const Text("Reel"),
                                      onTap: () {
                                        Navigator.pop(
                                          context,
                                        ); // close popup/drawer
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.girl_outlined),
                                      title: const Text("Post"),
                                      onTap: () {
                                        Navigator.pop(context);
                                        print("New Account clicked");
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.add),
                                      title: const Text("Story"),
                                      onTap: () {
                                        Navigator.pop(context);
                                        print("Account clicked");
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.home),
                                      title: const Text("Home"),
                                      onTap: () {
                                        Navigator.pop(context);
                                        print("Home clicked");
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.settings),
                                      title: const Text("Settings"),
                                      onTap: () {
                                        Navigator.pop(context);
                                        print("Settings clicked");
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.contact_mail),
                                      title: const Text("Contact Us"),
                                      onTap: () {
                                        Navigator.pop(context);
                                        print("Contact clicked");
                                      },
                                    ),
                                    const Divider(),
                                    ListTile(
                                      leading: const Icon(Icons.logout),
                                      title: const Text("Logout"),
                                      onTap: () {
                                        controlller.logout();
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.menu, size: 30),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true, // allows full height
                      backgroundColor: Colors.white,
                      builder: (context) {
                        return Container(
                          height: MediaQuery.of(context).size.height * 0.7,
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // drag indicator bar
                              Center(
                                child: Container(
                                  width: 60,
                                  height: 6,
                                  margin: const EdgeInsets.only(bottom: 20),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[400],
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),

                              Expanded(
                                child: ListView(
                                  children: [
                                    ListTile(
                                      leading: const Icon(Icons.dark_mode),
                                      title: const Text("Dark Mode"),
                                      onTap: () {
                                        final themeProvider =
                                            Provider.of<ThemProvider>(
                                              context,
                                              listen: false,
                                            );
                                        final isDark =
                                            themeProvider.themeMode ==
                                            ThemeMode.dark;

                                        themeProvider.toggleTheme(
                                          !isDark,
                                        ); // toggle between dark & light
                                        Navigator.pop(
                                          context,
                                        ); // close popup/drawer
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.person_add),
                                      title: const Text("New Account"),
                                      onTap: () {
                                        Navigator.pop(context);
                                        print("New Account clicked");
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.person),
                                      title: const Text("Account"),
                                      onTap: () {
                                        Navigator.pop(context);
                                        print("Account clicked");
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.home),
                                      title: const Text("Home"),
                                      onTap: () {
                                        Navigator.pop(context);
                                        print("Home clicked");
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.settings),
                                      title: const Text("Settings"),
                                      onTap: () {
                                        Navigator.pop(context);
                                        print("Settings clicked");
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.contact_mail),
                                      title: const Text("Contact Us"),
                                      onTap: () {
                                        Navigator.pop(context);
                                        print("Contact clicked");
                                      },
                                    ),
                                    const Divider(),
                                    ListTile(
                                      leading: const Icon(Icons.logout),
                                      title: const Text("Logout"),
                                      onTap: () {
                                        Navigator.pop(context);
                                        print("Logout clicked");
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Obx(() {
                        final profileFile = _controller.profile.value;
                        final imageUrl = profileFile.isNotEmpty
                            ? "http://192.168.2.12:8000${_controller.profile.value}"
                            : "https://i.pravatar.cc/300"; // fallback
                        return CircleAvatar(
                          radius: 40,
                          backgroundImage: NetworkImage(imageUrl),
                        );
                      }),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: Colors.blueAccent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.blueAccent,
                            width: 3,
                          ),
                        ),
                        child: Center(
                          child: GestureDetector(
                            onTap: () {
                              // your action
                            },
                            child: const Icon(
                              Icons.add,
                              size: 25, // smaller so it fits perfectly
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(width: 20),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        _postcontroller.postcount.value.toString(),
                        style: GoogleFonts.aBeeZee(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Text(
                      'Posts',
                      style: GoogleFonts.aBeeZee(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 20),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        followerController.followerCount.value.toString(),
                        style: GoogleFonts.aBeeZee(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Text(
                      'Followers',
                      style: GoogleFonts.aBeeZee(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 20),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Listfollow()),
                        );
                      },
                      child: Text(
                        _followingcontroller.followingCount.value.toString(),
                        style: GoogleFonts.aBeeZee(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Text(
                      'Following',
                      style: GoogleFonts.aBeeZee(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Obx(() {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    _controller.fullname.value,
                    style: GoogleFonts.aBeeZee(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _controller.bio.value,
                    style: GoogleFonts.aBeeZee(fontSize: 16),
                    textAlign: TextAlign.start,
                  ),
                ],
              );
            }),
          ),

          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return Editprofile();
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.black,
                    minimumSize: Size(150, 40),
                  ),
                  child: Text(
                    'Edit Profile',
                    style: GoogleFonts.aBeeZee(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.black,
                    minimumSize: Size(150, 40),
                  ),
                  child: Text(
                    'Share Profile',
                    style: GoogleFonts.aBeeZee(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: Icon(
                  Icons.grid_on,
                  size: 30,
                  color: selectindex == 0 ? primaryColor : Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    selectindex = 0;
                  });
                },
              ),

              IconButton(
                icon: Icon(
                  Icons.video_collection_outlined,
                  size: 30,
                  color: selectindex == 1 ? Colors.black : Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    selectindex = 1;
                  });
                },
              ),
              IconButton(
                icon: Icon(
                  Icons.person_pin_outlined,
                  size: 30,
                  color: selectindex == 2 ? Colors.black : Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    selectindex = 2;
                  });
                },
              ),
            ],
          ),
          Expanded(flex: 1, child: page[selectindex]),
        ],
      ),
    );
  }
}
