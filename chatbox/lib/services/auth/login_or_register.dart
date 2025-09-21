import 'package:flutter/material.dart';
import 'package:chatbox/pages/login_page.dart';
import 'package:chatbox/pages/register.dart';

// Widget này có nhiệm vụ hiển thị LoginPage hoặc RegisterPage
// tuỳ theo trạng thái hiện tại (showLogin)
class LoginOrRegister extends StatefulWidget {
  const LoginOrRegister({super.key});

  @override
  State<LoginOrRegister> createState() => _LoginOrRegisterState();
}

class _LoginOrRegisterState extends State<LoginOrRegister> {
  // true = hiển thị LoginPage, false = hiển thị RegisterPage
  bool showLogin = true;

  // Hàm đổi trạng thái giữa Login <-> Register
  void toggle() {
    setState(() {
      showLogin = !showLogin;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showLogin) {
      // Nếu showLogin = true => hiển thị trang đăng nhập
      return LoginPage(onTap: toggle);
    } else {
      // Nếu showLogin = false => hiển thị trang đăng ký
      return RegisterPage(onTap: toggle);
    }
  }
}
