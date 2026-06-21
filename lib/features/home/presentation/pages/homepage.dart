import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../auth/presentation/pages/login.dart';
import '../provider/user_provider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final usersState = context.watch<UserNotifier>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Homepage'),
        actions: [
          InkWell(
            onTap: () async {
              await FirebaseAuth.instance.signOut();
              if (!context.mounted) return;
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Login()),
              );
            },
            child: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            const SizedBox(height: 10),


            if (usersState.errorMessage != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  usersState.errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(hintText: 'Enter Name'),
            ),
            const SizedBox(height: 10),
            TextFormField(
              keyboardType: TextInputType.number,
              controller: ageController,
              decoration: const InputDecoration(hintText: 'Enter Age'),
            ),
            const SizedBox(height: 10),
            usersState.isLoading
                ? const CircularProgressIndicator()
                : InkWell(
                    onTap: () async {
                      final ok = await context.read<UserNotifier>().addUser(
                        nameController.text,
                        ageController.text,
                      );
                      if (!context.mounted) return;
                      if (ok) {
                        nameController.clear();
                        ageController.clear();
                      }
                    },
                    child: Container(
                      width: 100,
                      height: 50,
                      color: Colors.yellow.shade100,
                      child: const Center(child: Text('Add User')),
                    ),
                  ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: usersState.users.length,
                itemBuilder: (context, index) {
                  final user = usersState.users[index];
                  return Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      children: [
                        Text(user.name),
                        const SizedBox(width: 12),
                        Text('${user.age}'),
                        const Spacer(),
                        InkWell(
                          onTap: () {
                            context.read<UserNotifier>().deleteUser(user.id);
                          },
                          child: Container(
                            width: 100,
                            height: 50,
                            color: Colors.red.shade100,
                            child: const Center(child: Text('Delete')),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
