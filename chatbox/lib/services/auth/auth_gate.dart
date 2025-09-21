import 'package:chatbox/services/auth/login_or_register.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:chatbox/pages/home.dart';

// AuthGate: Quyết định người dùng vào trang nào
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // StreamBuilder lắng nghe trạng thái đăng nhập của FirebaseAuth
      body: StreamBuilder(
        stream: FirebaseAuth.instance
            .authStateChanges(), // Stream theo dõi login/logout
        builder: (context, snapshot) {
          // Nếu có dữ liệu => user đã đăng nhập
          if (snapshot.hasData) {
            return HomePage(); // Vào trang Home
          }
          // Nếu chưa đăng nhập
          else {
            return const LoginOrRegister(); // Vào trang Login/Register
          }
        },
      ),
    );
  }
}
