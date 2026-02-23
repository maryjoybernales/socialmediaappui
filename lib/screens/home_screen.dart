import 'package:flutter/material.dart';
import 'package:socialmedia_app/widgets/add_post_form.dart';
import 'package:socialmedia_app/widgets/post_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  void _showAddPostSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
        ),
        child: const AddPostForm(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Social'),
        centerTitle: true,
        elevation: 1,
      ),
      body: const PostList(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddPostSheet(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}