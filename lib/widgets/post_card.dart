import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmedia_app/models/post.dart';
import 'package:socialmedia_app/services/firestore_service.dart';

class PostCard extends StatelessWidget {
  final Post post;

  const PostCard({Key? key, required this.post}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context, listen: false);

    return Card(
      // ... Card styling ...
      child: Row(
        children: [
          // Vote Section (Column with IconButtons)
          // ...

          // Content Section (Column with title and content)
          // ...
        ],
      ),
    );
  }
}