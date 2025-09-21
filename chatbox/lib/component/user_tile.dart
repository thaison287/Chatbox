import 'package:flutter/material.dart';

// Widget hiển thị một ô người dùng (dùng trong danh sách bạn bè / user)
class UserTile extends StatelessWidget {
  final String text; // Tên hoặc email người dùng
  final void Function()? onTap; // Hàm gọi khi click vào ô

  const UserTile({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Khi người dùng bấm vào ô này sẽ gọi hàm onTap
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(
            context,
          ).colorScheme.secondary, // Màu nền lấy từ theme
          borderRadius: BorderRadius.circular(12), // Bo tròn góc
        ),
        margin: const EdgeInsets.symmetric(
          vertical: 5,
          horizontal: 25,
        ), // Khoảng cách ngoài
        padding: const EdgeInsets.all(20), // Khoảng cách trong
        child: Row(
          children: [
            const Icon(Icons.person), // Icon mặc định hình người
            const SizedBox(width: 20), // Khoảng cách giữa icon và text
            Text(text), // Hiển thị tên/email user
          ],
        ),
      ),
    );
  }
}
