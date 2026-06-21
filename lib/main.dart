import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/auth/presentation/pages/signup.dart';
import 'features/auth/presentation/provider/auth_provider.dart';
import 'features/home/presentation/provider/user_provider.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthNotifier>(create: (_) => AuthNotifier()),
        ChangeNotifierProvider<UserNotifier>(create: (_) => UserNotifier()),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Signup(),
      ),
    );
  }
}
