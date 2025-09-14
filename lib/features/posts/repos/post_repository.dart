import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class PostRepository {
  final _db = FirebaseFirestore.instance;
  final _storage = FirebaseStorage.instance;

  Future<void> createPost(String userId, String text) async {
    await _db.collection("posts").add({
      "userId": userId,
      "text": text,
      "createdAt": DateTime.now().millisecondsSinceEpoch,
    });
  }

  Future<String> uploadFile(File file, String userId) async {
    final ref = _storage
        .ref()
        .child("posts")
        .child(userId)
        .child("${DateTime.now().millisecondsSinceEpoch}.jpg");
    await ref.putFile(file);
    return await ref.getDownloadURL();
  }
}
