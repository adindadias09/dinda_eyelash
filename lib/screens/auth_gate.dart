import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../widgets/state_views.dart';
import 'home_screen.dart';
import 'login_screen.dart';

/// Manajemen sesi otomatis: StreamBuilder pada authStateChanges().
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthService().authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: LoadingView(message: 'Memeriksa sesi...'));
        }
        final user = snapshot.data;
        if (user != null) {
          return HomeScreen(key: ValueKey(user.uid));
        }
        return const LoginScreen();
      },
    );
  }
}
