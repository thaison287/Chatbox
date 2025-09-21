import 'package:chatbox/themes/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ChatBubble extends StatelessWidget {
  final String message; // Nội dung tin nhắn
  final bool
  isCurrentUser; // Xác định có phải tin nhắn của người dùng hiện tại hay không

  const ChatBubble({
    super.key,
    required this.message,
    required this.isCurrentUser,
  });

  @override
  Widget build(BuildContext context) {
    // Kiểm tra chế độ tối/sáng hiện tại từ ThemeProvider
    bool isDarkMode = Provider.of<ThemeProvider>(
      context,
      listen: false,
    ).isDarkMode;

    return Container(
      // Tạo nền và màu bong bóng chat
      decoration: BoxDecoration(
        color: isCurrentUser
            // Nếu là tin nhắn của người dùng hiện tại
            ? (isDarkMode ? Colors.green.shade600 : Colors.grey.shade500)
            // Nếu là tin nhắn của người khác
            : (isDarkMode ? Colors.grey.shade800 : Colors.grey.shade200),
        borderRadius: BorderRadius.circular(12), // Bo góc bong bóng
      ),
      padding: const EdgeInsets.all(16), // Khoảng cách trong bong bóng
      margin: const EdgeInsets.symmetric(
        vertical: 2.5,
        horizontal: 25,
      ), // Khoảng cách ngoài
      child: Text(
        message, // Hiển thị nội dung tin nhắn
        style: TextStyle(
          // Màu chữ phụ thuộc vào người gửi & chế độ tối/sáng
          color: isCurrentUser
              ? Colors.white
              : isDarkMode
              ? Colors.white
              : Colors.black,
        ),
      ),
    );
  }
}
