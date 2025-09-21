import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class AuthService {
  // Firebase Auth để xử lý đăng nhập / đăng ký / đăng xuất
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Firestore để lưu thông tin người dùng
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Lấy user hiện tại (nếu đã đăng nhập)
  User? getCurrentUser() {
    return _auth.currentUser;
  }

  // Lưu device token (FCM) vào Firestore
  Future<void> saveDeviceToken() async {
    String? token = await FirebaseMessaging.instance.getToken();

    if (token != null && getCurrentUser() != null) {
      await _firestore.collection("Users").doc(getCurrentUser()!.uid).update({
        'fcmToken': token,
      });
    }
  }

  // Đăng nhập bằng email & password
  Future<UserCredential?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      // Gọi Firebase Auth để đăng nhập
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Lưu thông tin user vào Firestore (ghi đè nếu đã tồn tại)
      await _firestore.collection("Users").doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'email': email,
      });

      // Cập nhật token
      await saveDeviceToken();

      return userCredential;
    } on FirebaseAuthException catch (e) {
      // Nếu có lỗi, ném exception với mã lỗi Firebase
      throw Exception(e.code);
    }
  }

  // Đăng ký tài khoản mới bằng email & password
  Future<UserCredential?> signUpWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      // Gọi Firebase Auth để tạo tài khoản mới
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      // Lưu thông tin user vào Firestore
      await _firestore.collection("Users").doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'email': email,
      });

      // Cập nhật token
      await saveDeviceToken();

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.code);
    }
  }

  // Đăng xuất
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
