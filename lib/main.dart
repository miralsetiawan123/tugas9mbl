import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:p9firebase/firebase_options.dart';
import 'package:p9firebase/home_page.dart';
import 'package:p9firebase/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'register dan login',
      debugShowCheckedModeBanner: false,
      home: AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _keepLoginAfterRegistration = false;

  void _onRegistrationStarted() {
    if (mounted) setState(() => _keepLoginAfterRegistration = true);
  }

  void _onRegistrationFailed() {
    if (mounted) setState(() => _keepLoginAfterRegistration = false);
  }

  void _onLoginSucceeded() {
    if (mounted) setState(() => _keepLoginAfterRegistration = false);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (snapshot.hasData && !_keepLoginAfterRegistration) {
          return const HomePage();
        }
        return LoginPage(
          onRegistrationStarted: _onRegistrationStarted,
          onRegistrationFailed: _onRegistrationFailed,
          onLoginSucceeded: _onLoginSucceeded,
        );
      },
    );
  }
}
