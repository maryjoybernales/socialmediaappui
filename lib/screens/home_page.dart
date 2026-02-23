import 'package:flutter/material.dart';
import 'package:socialmedia_app/widgets/add_post_form.dart';
import 'package:socialmedia_app/widgets/post_list.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reddit Clone'),
      ),
      body: Column(
        children: [
          AddPostForm(),
          PostList(),
        ],
      ),
    );
  }
}