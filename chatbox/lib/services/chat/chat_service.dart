import 'package:chatbox/models/messages.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatService {
  // Kết nối đến Firestore và Firebase Auth
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // 🔹 Lấy danh sách tất cả Users từ Firestore (stream => realtime update)
  Stream<List<Map<String, dynamic>>> getUsersStream() {
    return _firestore.collection("Users").snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final user = doc.data();
        return user; // Trả về Map chứa thông tin user
      }).toList();
    });
  }

  // 🔹 Gửi tin nhắn
  Future<void> sendMessage(String receiverID, message) async {
    // Lấy thông tin user hiện tại
    final String currentUserID = _auth.currentUser!.uid;
    final String currentUserEmail = _auth.currentUser!.email!;
    final Timestamp timestamp = Timestamp.now();

    // Tạo đối tượng tin nhắn mới
    Messages newMessage = Messages(
      senderID: currentUserID,
      senderEmail: currentUserEmail,
      receiverID: receiverID,
      message: message,
      timestamp: timestamp,
    );

    // Tạo ID phòng chat (dựa trên senderID và receiverID, sắp xếp để không bị trùng ngược)
    List<String> ids = [currentUserID, receiverID];
    ids.sort(); // VD: [A, B] => "A_B"
    String chatRoomID = ids.join('_');

    // Lưu tin nhắn vào Firestore trong collection "chat_rooms/{chatRoomID}/messages"
    await _firestore
        .collection("chat_rooms")
        .doc(chatRoomID)
        .collection("messages")
        .add(newMessage.toMap());
  }

  // 🔹 Lấy stream tin nhắn giữa 2 user
  Stream<QuerySnapshot> getMessages(String userID, otherUserID) {
    // Tạo ID phòng chat dựa trên 2 userID (sắp xếp để thống nhất)
    List<String> ids = [userID, otherUserID];
    ids.sort();
    String chatRoomID = ids.join('_');

    // Lấy danh sách tin nhắn từ Firestore, sắp xếp theo thời gian gửi (từ cũ -> mới)
    return _firestore
        .collection("chat_rooms")
        .doc(chatRoomID)
        .collection("messages")
        .orderBy(
          "timestamp",
          descending: false,
        ) // false = tin cũ trước, mới sau
        .snapshots();
  }
}
