import 'package:flutter/material.dart';
import 'Register.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const Color mainColor = Color(0xFF0997A4);

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool hidePassword = true;
  bool isEmailValid = false;

  void checkEmail(String value) {
    setState(() {
      isEmailValid = value.contains('@') && value.contains('.');
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logo = Image.asset(
      'assets/images/beltei_U.png',
      width: 110,
    );

    final username = Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: TextFormField(
        controller: emailController,
        keyboardType: TextInputType.emailAddress,
        onChanged: checkEmail,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          hintText: 'Email',
          prefixIcon: const Icon(Icons.mail),
          suffixIcon: isEmailValid
              ? const Icon(Icons.check_circle, color: mainColor)
              : null,
        ),
      ),
    );

    final password = Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
      child: TextFormField(
        controller: passwordController,
        obscureText: hidePassword,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          hintText: 'Password',
          prefixIcon: const Icon(Icons.lock),
          suffixIcon: IconButton(
            icon: Icon(
              hidePassword ? Icons.visibility_off : Icons.visibility,
            ),
            onPressed: () {
              setState(() {
                hidePassword = !hidePassword;
              });
            },
          ),
        ),
      ),
    );

    final forgetPasswordButton = Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton(
            onPressed: () {},
            child: const Text("ភ្លេចលេខសម្ងាត់?"),
          ),
        ],
      ),
    );

    final loginButton = Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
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
          onPressed: isEmailValid
              ? () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Login clicked")),
            );
          }
              : null,
          child: const Text(
            "ចូលប្រើប្រាស់",
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
      ),
    );

    final noAccountButton = Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("មិនមានគណនីទេ?"),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const RegisterScreen(),
                ),
              );
            },
            child: const Text("ចុះឈ្មោះ"),
          ),
        ],
      ),
    );

    final orSocialWidget = Padding(
      padding: const EdgeInsets.only(right: 16, left: 16),
      child: Row(
        children: const [
          Expanded(child: Divider()),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text("ឬក៏"),
          ),
          Expanded(child: Divider()),
        ],
      ),
    );

    final facebookAndGoogle = Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.facebook, color: Colors.blue, size: 28),
          SizedBox(width: 20),
          Icon(Icons.g_mobiledata_outlined, color: Colors.red, size: 42),
        ],
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                logo,
                const SizedBox(height: 30),
                username,
                const SizedBox(height: 10),
                password,
                forgetPasswordButton,
                const SizedBox(height: 10),
                loginButton,
                noAccountButton,
                orSocialWidget,
                facebookAndGoogle,
              ],
            ),
          ),
        ),
      ),
    );
  }
}