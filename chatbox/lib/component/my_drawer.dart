import 'package:chatbox/services/auth/auth_service.dart';
import 'package:chatbox/pages/setting.dart';
import 'package:flutter/material.dart';

// Drawer (menu bên trái) dùng trong ứng dụng
class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  // Hàm đăng xuất
  void logout() {
    final auth = AuthService();
    auth.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Phần trên của Drawer
          Column(
            children: [
              // Header (logo hoặc icon app)
              DrawerHeader(
                child: Center(
                  child: Icon(
                    Icons.message,
                    color: Theme.of(context).colorScheme.primary,
                    size: 40,
                  ),
                ),
              ),

              // Trang chủ
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  title: const Text('Trang chủ'),
                  leading: const Icon(Icons.home),
                  onTap: () {
                    Navigator.pop(context); // Đóng Drawer
                  },
                ),
              ),

              // Cài đặt
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  title: const Text('Cài đặt'),
                  leading: const Icon(Icons.settings),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SettingPage(),
                      ),
                    );
                  },
                ),
              ),

              // Đăng xuất
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  title: const Text('Đăng xuất'),
                  leading: const Icon(Icons.logout),
                  onTap: logout,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
