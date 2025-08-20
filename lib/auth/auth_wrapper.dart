import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:task4/auth/login.dart';
import 'package:task4/views/home_view.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // لسه بيجيب الداتا من Firebase
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // لو في يوزر مسجل دخول
        if (snapshot.hasData) {
          return const HomeView();
        }

        // لو مفيش يوزر → روح للـ Login
        return const Login();
      },
    );
  }
}
