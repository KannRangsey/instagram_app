import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/Binding/binding.dart';
import 'package:flutter_application_1/app/Binding/main_buinding.dart';
import 'package:flutter_application_1/app/middalware/min_midalware.dart';
import 'package:flutter_application_1/app/switch/mode.dart';
import 'package:flutter_application_1/app/views/login/login.dart';
import 'package:flutter_application_1/app/views/login/signup.dart';
import 'package:flutter_application_1/app/views/wegite/mainpage.dart';
import 'package:get/get.dart'; // GetX
import 'package:flutter_application_1/app/treanslate/translate.dart';
import 'package:provider/provider.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init();
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemProvider(), // ✅ provide theme provider
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemProvider>(context);

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      // home: const Flastscreen(),
      initialRoute: '/main',
      getPages: [
        GetPage(
          name: '/login',
          page: () => const Login(),
          binding: AuthBinding(),
        ),
        GetPage(name: '/signup', page: () => Signup(), binding: AuthBinding()),
        GetPage(
          name: '/main',
          page: () => const MainPage(),
          binding: MainBuinding(),
          middlewares: [MinMidalware()],
        ),
      ],
      theme: ThemeData.light().copyWith(primaryColor: Colors.blueAccent),
      darkTheme: ThemeData.dark().copyWith(primaryColor: Colors.blueAccent),
      themeMode: themeProvider.themeMode,
      translations: AppTranslate(),
      locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),
    );
  }
}
