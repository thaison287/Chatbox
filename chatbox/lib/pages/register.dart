import 'package:chatbox/services/auth/auth_service.dart';
import 'package:flutter/material.dart';

import '../component/my_button.dart';
import '../component/my_textfield.dart';

class RegisterPage extends StatelessWidget {
  // Controller để lấy dữ liệu từ TextField
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  // Hàm callback để chuyển sang màn hình Login
  final void Function()? onTap;

  RegisterPage({super.key, required this.onTap});

  // Hàm xử lý đăng ký
  void register(BuildContext context) async {
    final _auth = AuthService();

    // Kiểm tra mật khẩu và xác nhận mật khẩu có giống nhau không
    if (passwordController.text == confirmPasswordController.text) {
      try {
        // Gọi hàm đăng ký trong AuthService
        await _auth.signUpWithEmailAndPassword(
          emailController.text.trim(), // loại bỏ khoảng trắng thừa
          passwordController.text.trim(),
        );
      } catch (e) {
        // Nếu có lỗi thì hiển thị hộp thoại thông báo
        showDialog(
          context: context,
          builder: (context) => AlertDialog(title: Text(e.toString())),
        );
      }
    } else {
      // Nếu mật khẩu không khớp thì báo lỗi
      showDialog(
        context: context,
        builder: (context) => AlertDialog(title: Text("Mật khẩu không khớp!")),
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
          // Icon logo hoặc biểu tượng chat
          Icon(
            Icons.message,
            size: 60,
            color: Theme.of(context).colorScheme.primary,
          ),

          const SizedBox(height: 50),

          // Tiêu đề màn hình
          Text(
            "Hãy tạo tài khoản cho bạn!",
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 25),

          // Ô nhập email
          MyTextField(
            hintText: "Email",
            obscureText: false,
            controller: emailController,
            focusNode: null,
          ),

          const SizedBox(height: 10),

          // Ô nhập mật khẩu
          MyTextField(
            hintText: "Mật khẩu",
            obscureText: true,
            controller: passwordController,
            focusNode: null,
          ),

          const SizedBox(height: 10),

          // Ô nhập lại mật khẩu
          MyTextField(
            hintText: "Xác nhận mật khẩu",
            obscureText: true,
            controller: confirmPasswordController,
            focusNode: null,
          ),

          const SizedBox(height: 25),

          // Nút đăng ký
          MyButton(text: "Đăng ký", onTap: () => register(context)),

          const SizedBox(height: 25),

          // Chuyển sang trang đăng nhập
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Đã có tài khoản?",
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
              ),
              GestureDetector(
                onTap: onTap,
                child: Text(
                  "Đăng nhập ngay",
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
