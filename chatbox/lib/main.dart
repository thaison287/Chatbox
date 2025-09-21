import 'package:chatbox/api/firebase_api.dart';
import 'package:chatbox/themes/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:chatbox/firebase_options.dart';
import 'package:chatbox/services/auth/auth_gate.dart';
import 'package:provider/provider.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

// Hàm xử lý thông báo khi app chạy nền/đóng
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Thông báo (background): ${message.notification?.title}");
}

void main() async {
  // Đảm bảo Flutter binding đã được khởi tạo trước khi gọi Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // Khởi tạo Firebase với cấu hình trong firebase_options.dart
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseApi().initNotifications();

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Khởi chạy ứng dụng, đồng thời inject ThemeProvider bằng Provider
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(), // 🔹 Provider quản lý theme
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Ẩn banner "debug"
      // Trang đầu tiên sẽ là AuthGate (xử lý kiểm tra đăng nhập)
      home: const AuthGate(),

      // Áp dụng theme từ ThemeProvider
      theme: Provider.of<ThemeProvider>(context).themeData,
    );
  }
}
