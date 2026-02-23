import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:socialmedia_app/models/post.dart';

class FirestoreService {
  final CollectionReference _postsCollection = FirebaseFirestore.instance.collection('posts');

  Future<void> addPost({required String title, required String content}) {
    return _postsCollection.add({
      'title': title,
      'content': content,
      'votes': 0,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> vote(Post post, int newVote) {
    // Use FieldValue.increment to avoid race conditions.
    return _postsCollection.doc(post.id).update({'votes': FieldValue.increment(newVote)});
  }

  Stream<List<Post>> getPosts() {
    return _postsCollection.orderBy('votes', descending: true).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Post.fromFirestore(doc)).toList();
    });
  }
}
