import 'package:cloud_firestore/cloud_firestore.dart';

class BookController {
  final CollectionReference<Map<String, dynamic>> _books =
      FirebaseFirestore.instance.collection('books');

  Stream<QuerySnapshot<Map<String, dynamic>>> streamBooks() {
    return _books.orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> createBooks({
    required String title,
    required String author,
  }) {
    return _books.add({
      'title': title,
      'author': author,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}
