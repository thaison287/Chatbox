import 'package:chatbox/services/auth/auth_service.dart';
import 'package:chatbox/component/my_button.dart';
import 'package:chatbox/component/my_textfield.dart';
import 'package:flutter/material.dart';

// Màn hình đăng nhập
class LoginPage extends StatelessWidget {
  // Controller để lấy dữ liệu từ ô nhập email và mật khẩu
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Callback: khi người dùng bấm "Đăng ký ngay" thì chuyển sang trang đăng ký
  final void Function()? onTap;

  LoginPage({super.key, required this.onTap});

  // Hàm xử lý đăng nhập
  void login(BuildContext context) async {
    final authService = AuthService();

    try {
      // Gọi AuthService để đăng nhập bằng email và password
      await authService.signInWithEmailAndPassword(
        emailController.text,
        passwordController.text,
      );
    } catch (e) {
      // Nếu có lỗi → hiện dialog báo lỗi
      showDialog(
        context: context,
        builder: (context) => AlertDialog(title: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon logo tin nhắn
          Icon(
            Icons.message,
            size: 60,
            color: Theme.of(context).colorScheme.primary,
          ),

          const SizedBox(height: 50),

          // Lời chào
          Text(
            "Chào mừng bạn quay lại!",
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 25),

          // Ô nhập Email
          MyTextField(
            hintText: "Email",
            obscureText: false,
            controller: emailController,
            focusNode:
                null, // bạn có thể thay bằng FocusNode() nếu muốn quản lý focus
          ),

          const SizedBox(height: 10),

          // Ô nhập mật khẩu
          MyTextField(
            hintText: "Mật khẩu",
            obscureText: true,
            controller: passwordController,
            focusNode: null,
          ),

          const SizedBox(height: 25),

          // Nút Đăng nhập
          MyButton(text: "Đăng nhập", onTap: () => login(context)),

          const SizedBox(height: 25),

          // Chuyển sang trang đăng ký
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Chưa có tài khoản?",
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
              ),
              GestureDetector(
                onTap: onTap, // Khi bấm thì gọi callback → sang RegisterPage
                child: Text(
                  "Đăng ký ngay",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
