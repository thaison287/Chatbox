import 'package:chatbox/component/my_drawer.dart';
import 'package:chatbox/component/user_tile.dart';
import 'package:chatbox/pages/chat.dart';
import 'package:chatbox/services/auth/auth_service.dart';
import 'package:chatbox/services/chat/chat_service.dart';
import 'package:flutter/material.dart';

// Màn hình chính của ứng dụng sau khi đăng nhập
class HomePage extends StatelessWidget {
  HomePage({super.key});

  // Dùng để thao tác với Firestore: lấy danh sách user, gửi/nhận tin nhắn
  final ChatService _chatService = ChatService();

  // Dùng để thao tác với Firebase Auth: lấy user hiện tại, đăng xuất,...
  final AuthService _authService = AuthService();

  // Hàm đăng xuất
  void logout() {
    final auth = AuthService();
    auth.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text('Trang chủ'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.grey,
        elevation: 0,
      ),

      // Menu bên trái (drawer) chứa các chức năng phụ (ví dụ: đăng xuất)
      drawer: MyDrawer(),

      // Hiển thị danh sách người dùng
      body: _buildUserList(),
    );
  }

  // Xây dựng danh sách người dùng từ stream (Firestore)
  Widget _buildUserList() {
    return StreamBuilder(
      stream: _chatService
          .getUsersStream(), // Lắng nghe dữ liệu user từ Firestore
      builder: (context, snapshot) {
        // Nếu có lỗi trong quá trình load
        if (snapshot.hasError) {
          return const Text("Error");
        }

        // Trong khi đang load dữ liệu
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Text("Loading...");
        }

        // Khi có dữ liệu → hiển thị danh sách user
        return ListView(
          children: snapshot.data!
              .map<Widget>((userData) => _buildUserListItem(userData, context))
              .toList(),
        );
      },
    );
  }

  // Xây dựng từng item của danh sách user
  Widget _buildUserListItem(
    Map<String, dynamic> userData,
    BuildContext context,
  ) {
    // Không hiển thị chính mình trong danh sách chat
    if (userData["email"] != _authService.getCurrentUser()!.email) {
      return UserTile(
        text: userData["email"], // Hiển thị email user
        onTap: () {
          // Khi nhấn vào user → chuyển sang trang ChatPage để nhắn tin
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatPage(
                receiverEmail: userData["email"],
                receiverID: userData["uid"],
              ),
            ),
          );
        },
      );
    } else {
      // Nếu là user hiện tại thì không hiển thị
      return Container();
    }
  }
}
