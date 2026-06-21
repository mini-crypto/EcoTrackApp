import 'package:class_1/features/auth/presentation/pages/login.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/auth_provider.dart';


class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();

  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthNotifier>();

    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 50),
                const Text('Signup', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                if (auth.errorMessage != null)
                  Text(
                    auth.errorMessage!,
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: emailcontroller,
                  decoration: const InputDecoration(
                    hintText: 'Email Address ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  obscureText: true,
                  controller: passwordcontroller,
                  decoration: const InputDecoration(
                    hintText: 'Password ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                auth.isLoading
                    ? const CircularProgressIndicator(color: Colors.red)
                    : InkWell(
                  onTap: () async {
                    final ok = await context.read<AuthNotifier>().signUp(
                      emailcontroller.text,
                      passwordcontroller.text,
                    );
                    if (!context.mounted) return;
                    if (ok) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const Login()),
                      );
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    color: Colors.yellow,
                    child: const Center(child: Text('SignUp', style: TextStyle(fontWeight: FontWeight.bold))),
                  ),
                ),
                const SizedBox(height: 20),
                InkWell(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const Login()),
                    );
                  },
                  child: const Text('Already have an account? SignIn'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}