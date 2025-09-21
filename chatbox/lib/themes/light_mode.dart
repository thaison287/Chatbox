import 'package:flutter/material.dart';

// 🔹 Khai báo theme cho chế độ Light Mode
ThemeData lightMode = ThemeData(
  colorScheme: ColorScheme.light(
    // Màu nền chính của toàn app (background)
    background: Colors.grey.shade300,

    // Màu chủ đạo (ví dụ: AppBar, button, container)
    primary: Colors.grey.shade500,

    // Màu phụ (các thành phần bổ sung, ví dụ card, border nhẹ)
    secondary: Colors.grey.shade200,

    // Màu nhấn thêm (thường cho container, box, vùng sáng)
    tertiary: Colors.white,

    // Màu đối nghịch với primary (thường cho text trên nền sáng)
    inversePrimary: Colors.grey.shade900,
  ),
);
