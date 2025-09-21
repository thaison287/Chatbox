import 'package:flutter/material.dart';

// 🔹 Khai báo theme cho chế độ Dark Mode
ThemeData darkMode = ThemeData(
  colorScheme: ColorScheme.dark(
    // Màu nền chính của toàn app (background)
    background: Colors.grey.shade900,

    // Màu chủ đạo (ví dụ: AppBar, nút bấm, container)
    primary: Colors.grey.shade600,

    // Màu phụ (các thành phần bổ sung, ví dụ icon, border nhẹ)
    secondary: Colors.grey.shade700,

    // Màu nhấn thêm (thường dùng cho card, box, widget phụ)
    tertiary: Colors.grey.shade800,

    // Màu đối nghịch với primary (thường để text hiển thị rõ hơn trên nền tối)
    inversePrimary: Colors.grey.shade300,
  ),
);
