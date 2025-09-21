import 'package:flutter/material.dart';

// Widget TextField tùy chỉnh để tái sử dụng nhiều nơi
class MyTextField extends StatelessWidget {
  final String hintText; // Gợi ý hiển thị khi ô trống
  final bool obscureText; // Ẩn/hiện ký tự (dùng cho mật khẩu)
  final TextEditingController controller; // Điều khiển và lấy giá trị nhập
  final FocusNode? focusNode; // Quản lý trạng thái focus (con trỏ nhập)

  const MyTextField({
    super.key,
    required this.hintText,
    required this.obscureText,
    required this.controller,
    required this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Khoảng cách 2 bên lề
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: TextField(
        obscureText: obscureText, // true = hiển thị dấu • thay cho ký tự
        controller: controller, // kết nối với controller để lấy dữ liệu nhập
        focusNode: focusNode, // cho phép theo dõi & thay đổi trạng thái focus
        decoration: InputDecoration(
          // Viền khi chưa focus
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.tertiary,
            ),
          ),
          // Viền khi đang focus
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          // Màu nền của ô nhập
          fillColor: Theme.of(context).colorScheme.secondary,
          filled: true,

          // Gợi ý text khi chưa nhập
          hintText: hintText,
          hintStyle: TextStyle(color: Theme.of(context).colorScheme.primary),
        ),
      ),
    );
  }
}
