import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('home_title'.tr), // auto translate
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language_outlined),
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'km',
                child: Row(
                  children: [
                    Image.network(
                      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/83/Flag_of_Cambodia.svg/800px-Flag_of_Cambodia.svg.png',
                      width: 24,
                      height: 24,
                    ),
                    const SizedBox(width: 8),
                    Text('language_kh'.tr),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'en',
                child: Row(
                  children: [
                    Image.network(
                      'https://upload.wikimedia.org/wikipedia/en/thumb/a/ae/Flag_of_the_United_Kingdom.svg/800px-Flag_of_the_United_Kingdom.svg.png',
                      width: 24,
                      height: 24,
                    ),
                    const SizedBox(width: 8),
                    Text('language_en'.tr),
                  ],
                ),
              ),
            ],
            onSelected: (value) {
              if (value == 'km') {
                Get.updateLocale(const Locale('km', 'KH')); // Switch to Khmer
              } else if (value == 'en') {
                Get.updateLocale(const Locale('en', 'US')); // Switch to English
              }
            },
          ),
        ],
      ),
      body: Center(
        child: Text('home_title'.tr, style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}
