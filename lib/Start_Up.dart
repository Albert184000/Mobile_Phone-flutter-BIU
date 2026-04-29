import 'package:flutter/material.dart';
import 'login_screen.dart';

class StartUp extends StatelessWidget {
  const StartUp({super.key});

  static const Color mainColor = Color(0xFF0997A4);

  @override
  Widget build(BuildContext context) {
    final logo = Image.asset(
      'assets/images/beltei_U.png',
      width: 120,
    );

    final slogan = const Text(
      "The Future of Global Leaders",
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    );

    final getStartButton = Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: SizedBox(
        height: 45,
        width: MediaQuery.of(context).size.width,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: mainColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
          ),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const LoginScreen(),
              ),
            );
          },
          child: const Text(
            "ចាប់ផ្តើម",
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    logo,
                    const SizedBox(height: 30),
                    slogan,
                  ],
                ),
              ),
              getStartButton,
            ],
          ),
        ),
      ),
    );
  }
}