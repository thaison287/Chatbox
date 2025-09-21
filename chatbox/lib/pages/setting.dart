import 'package:chatbox/themes/theme_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Màu nền theo theme
      backgroundColor: Theme.of(context).colorScheme.background,

      // Thanh AppBar trên cùng
      appBar: AppBar(
        title: const Text('Cài đặt'), // Tiêu đề
        backgroundColor: Colors.transparent, // Trong suốt
        foregroundColor: Colors.grey, // Màu chữ
        elevation: 0, // Bỏ đổ bóng
      ),

      // Nội dung chính
      body: Container(
        // Màu nền và bo góc
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(25), // Khoảng cách ngoài
        padding: const EdgeInsets.all(15), // Khoảng cách trong
        // Hàng chứa chữ và công tắc
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Văn bản hiển thị
            const Text("Chế độ tối"),

            // Nút chuyển chế độ sáng / tối
            CupertinoSwitch(
              // Lấy trạng thái hiện tại từ ThemeProvider
              value: Provider.of<ThemeProvider>(
                context,
                listen: false,
              ).isDarkMode,

              // Khi gạt công tắc => gọi toggleTheme()
              onChanged: (value) => Provider.of<ThemeProvider>(
                context,
                listen: false,
              ).toggleTheme(),
            ),
          ],
        ),
      ),
    );
  }
}
