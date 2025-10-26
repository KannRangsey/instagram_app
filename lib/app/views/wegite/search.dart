import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/views/wegite/igtv.dart';
import 'package:google_fonts/google_fonts.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  final List<String> name = const [
    'IGTV',
    'Shop',
    'Style',
    'Sports',
    'Auto',
    'More',
    'Profile',
    'Location',
  ];

  final List<IconData> icons = const [
    Icons.tv_outlined,
    Icons.shopping_bag_outlined,
    Icons.style_outlined,
    Icons.sports_basketball_outlined,
    Icons.directions_car_outlined,
    Icons.more_horiz_outlined,
    Icons.person_outline,
    Icons.location_on_outlined,
  ];

  /// 🔹 Pages for each category
  final List<Widget> pages = [
    Center(child: Igtv()),
    const Center(child: Text("Shop Page")),
    const Center(child: Text("Style Page")),
    const Center(child: Text("Sports Page")),
    const Center(child: Text("Auto Page")),
    const Center(child: Text("More Page")),
    const Center(child: Text("Profile Page")),
    const Center(child: Text("Location Page")),
  ];

  int selectindex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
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
              ],
            ),
          ),

          // 🔹 Horizontal menu
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: name.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectindex = index;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: selectindex == index
                          ? Colors.red[100]
                          : Colors.grey[200],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          icons[index],
                          size: 22,
                          color: selectindex == index
                              ? Colors.red
                              : Colors.blue,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          name[index],
                          style: GoogleFonts.aBeeZee(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: selectindex == index
                                ? Colors.red
                                : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // 🔹 Show selected page here
          Expanded(child: pages[selectindex]),
        ],
      ),
    );
  }
}
