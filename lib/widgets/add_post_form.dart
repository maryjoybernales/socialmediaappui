import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmedia_app/services/firestore_service.dart';

class AddPostForm extends StatefulWidget {
  const AddPostForm({Key? key}) : super(key: key);

  @override
  _AddPostFormState createState() => _AddPostFormState();
}

class _AddPostFormState extends State<AddPostForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _submitPost() async {
    // First, validate the form. If it's not valid, do nothing.
    if (!(_formKey.currentState?.validate() ?? false)) return;

    // Set the loading state to show a progress indicator on the button.
    setState(() => _isLoading = true);

    // FIX: Capture context before the async operation.
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    try {
      final firestoreService = Provider.of<FirestoreService>(context, listen: false);
      await firestoreService.addPost(
        title: _titleController.text.trim(),
        content: _contentController.text.trim(),
      );

      // If the post is submitted successfully, and the widget is still visible,
      // close the bottom sheet using the captured navigator.
      if (mounted) navigator.pop();

    } catch (e) {
      // If an error occurs, and the widget is still visible, show an error message.
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text('Failed to add post: $e')),
        );
        // Also, reset the loading state so the user can try again.
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      // This padding ensures the form moves up when the keyboard appears.
      padding: MediaQuery.of(context).viewInsets,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Create a New Post', style: Theme.of(context).textTheme.headline5),
              const SizedBox(height: 24),
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(labelText: 'Title'),
                validator: (value) => value!.trim().isEmpty ? 'Please enter a title' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contentController,
                decoration: InputDecoration(labelText: 'Content'),
                maxLines: 4,
                validator: (value) => value!.trim().isEmpty ? 'Please enter content' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                onPressed: _isLoading ? null : _submitPost,
                child: _isLoading
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('POST'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}