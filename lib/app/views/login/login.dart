import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/colors/color.dart';
import 'package:flutter_application_1/app/controller/login_controller.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final authcontroler = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          PopupMenuButton(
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
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Instagram'
                    .tr, // Assuming 'login_title' is defined in translations
                style: GoogleFonts.pacifico(fontSize: 30),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  labelText: 'username'
                      .tr, // Assuming 'username' is defined in translations
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your username';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  labelText: 'password'
                      .tr, // Assuming 'password' is defined in translations
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  if (value.length < 8) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: TextButton(
                  onPressed: () {},
                  child: Text('forgot_password'.tr),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: infoColor,
                        ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final email = emailController.text;
                            final password = passwordController.text;
                            authcontroler.Login(
                              email: email,
                              password: password,
                            );
                          }
                        },
                        child: Text(
                          'login'.tr,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextButton.icon(
                onPressed: () {},
                label: Text('login_with_facebook'.tr),
                icon: const Icon(Icons.facebook, size: 30, color: Colors.blue),
              ),
              Row(
                children: [
                  const Expanded(
                    child: Divider(color: Colors.black, thickness: 1),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Text(
                      'or'.tr,
                    ), // Assuming 'or' is defined in translations
                  ),
                  const Expanded(
                    child: Divider(color: Colors.black, thickness: 1),
                  ),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'don\'t_have_account'
                        .tr, // Assuming 'dont_have_account' is defined in translations
                  ),
                  TextButton(
                    onPressed: () {
                      Get.toNamed('/signup');
                    },
                    child: Text(
                      'sign_up'.tr,
                    ), // Assuming 'sign_up' is defined in translations
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
