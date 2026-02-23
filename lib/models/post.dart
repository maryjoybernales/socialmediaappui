import 'package:cloud_firestore/cloud_firestore.dart';

class Post {
  final String id;
  final String title;
  final String content;
  final int votes;
  final Timestamp? createdAt;

  Post({
    required this.id,
    required this.title,
    required this.content,
    required this.votes,
    this.createdAt,
  });

  factory Post.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Post(
      id: doc.id,
      title: data['title'] ?? '',
      content: data['content'] ?? '',
      votes: (data['votes'] as num? ?? 0).toInt(),
      createdAt: data['createdAt'] as Timestamp?,
    );
  }
}
