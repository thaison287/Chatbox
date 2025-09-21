import 'package:flutter/material.dart';

// Nút bấm tùy chỉnh (Custom Button)
class MyButton extends StatelessWidget {
  final void Function()? onTap; // Hàm gọi khi người dùng nhấn nút
  final String text; // Nội dung văn bản hiển thị trên nút

  const MyButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Bắt sự kiện chạm vào nút
      onTap: onTap,
      child: Container(
        // Thiết kế giao diện nút
        decoration: BoxDecoration(
          color: Theme.of(
            context,
          ).colorScheme.secondary, // Màu nền lấy theo theme
          borderRadius: BorderRadius.circular(8), // Bo góc
        ),
        padding: const EdgeInsets.all(25), // Khoảng cách bên trong
        margin: const EdgeInsets.symmetric(horizontal: 25), // Khoảng cách 2 bên
        child: Center(
          // Hiển thị văn bản ở giữa nút
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white, // Đặt màu chữ dễ nhìn hơn
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
