import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  static const Color mainColor = Color(0xFF0997A4);

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool hidePassword = true;
  bool isNameValid = false;
  bool isEmailValid = false;

  void checkName(String value) {
    setState(() {
      isNameValid = value.trim().length >= 2;
    });
  }

  void checkEmail(String value) {
    setState(() {
      isEmailValid = value.contains('@') && value.contains('.');
    });
  }

  @override
  void dispose() {
    nameController.dispose();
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

    final name = Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: TextFormField(
        controller: nameController,
        onChanged: checkName,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          hintText: 'Name',
          prefixIcon: const Icon(Icons.person),
          suffixIcon: isNameValid
              ? const Icon(Icons.check_circle, color: mainColor)
              : null,
        ),
      ),
    );

    final email = Padding(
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

    final registerButton = Padding(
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
          onPressed: isNameValid && isEmailValid
              ? () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Register clicked")),
            );
          }
              : null,
          child: const Text(
            "ចុះឈ្មោះ",
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
      ),
    );

    final haveAccountButton = Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("មានគណនីរួចហើយ?"),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("ចូលប្រើប្រាស់"),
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
                name,
                const SizedBox(height: 10),
                email,
                const SizedBox(height: 10),
                password,
                const SizedBox(height: 10),
                registerButton,
                haveAccountButton,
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