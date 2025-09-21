import 'package:cloud_firestore/cloud_firestore.dart';

// Model tin nhắn (message) để lưu vào Firestore
class Messages {
  final String senderID; // ID của người gửi
  final String senderEmail; // Email người gửi
  final String receiverID; // ID của người nhận
  final String message; // Nội dung tin nhắn
  final Timestamp
  timestamp; // Thời gian gửi tin nhắn (kiểu Firestore Timestamp)

  Messages({
    required this.senderID,
    required this.senderEmail,
    required this.receiverID,
    required this.message,
    required this.timestamp,
  });

  // Chuyển đối tượng Messages thành Map (dùng để lưu vào Firestore)
  Map<String, dynamic> toMap() {
    return {
      'senderID': senderID,
      'senderEmail': senderEmail,
      'receiverID': receiverID,
      'message': message,
      'timestamp': timestamp,
    };
  }

  // (Gợi ý) Hàm chuyển Map từ Firestore thành Messages (deserialize)
  factory Messages.fromMap(Map<String, dynamic> map) {
    return Messages(
      senderID: map['senderID'],
      senderEmail: map['senderEmail'],
      receiverID: map['receiverID'],
      message: map['message'],
      timestamp: map['timestamp'],
    );
  }
}
