import 'package:chatbox/themes/dark_mode.dart';
import 'package:chatbox/themes/light_mode.dart';
import 'package:flutter/material.dart';

// 🔹 Provider để quản lý và thay đổi theme (Light / Dark)
class ThemeProvider extends ChangeNotifier {
  // Mặc định theme sẽ là Light Mode
  ThemeData _themeData = lightMode;

  // Getter để lấy theme hiện tại
  ThemeData get themeData => _themeData;

  // Kiểm tra xem hiện tại có phải Dark Mode không
  bool get isDarkMode => _themeData == darkMode;

  // Setter để thay đổi theme và thông báo cho UI update lại
  set themeData(ThemeData theme) {
    _themeData = theme;
    notifyListeners(); // Báo cho widget lắng nghe provider cập nhật lại giao diện
  }

  // Hàm chuyển đổi giữa Light Mode và Dark Mode
  void toggleTheme() {
    if (_themeData == darkMode) {
      themeData = lightMode; // Nếu đang dark thì chuyển sang light
    } else {
      themeData = darkMode; // Nếu đang light thì chuyển sang dark
    }
  }
}
