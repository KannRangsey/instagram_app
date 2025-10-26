import 'package:flutter/material.dart';
class Reela extends StatefulWidget {
  const Reela({super.key});

  @override
  State<Reela> createState() => _ReelaState();
}

class _ReelaState extends State<Reela> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        scrollDirection: Axis.vertical,
        itemCount: 6,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 3,
          crossAxisSpacing: 5,
          mainAxisExtent: 200,
        ),
        itemBuilder: (BuildContext context, index) {
          return Container(
            decoration: BoxDecoration(color: Colors.grey),
            child: Center(child: Text("video")),
          );
        },
      ),
    );
  }
}
