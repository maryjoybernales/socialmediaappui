import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  // Ensure Flutter bindings are initialized before calling Firebase.
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Firebase.
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reddit Clone',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: HomePage(),
    );
  }
}

// Converted to a StatefulWidget to manage state correctly.
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // State and controllers are now part of the State class.
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

  final CollectionReference postsCollection =
  FirebaseFirestore.instance.collection('posts');

  // Dispose controllers when the widget is removed from the widget tree.
  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  void addPost() {
    final String title = titleController.text;
    final String content = contentController.text;
    if (title.isNotEmpty && content.isNotEmpty) {
      postsCollection.add({
        'title': title,
        'content': content,
        'votes': 0,
        'createdAt': FieldValue.serverTimestamp(),
      });
      titleController.clear();
      contentController.clear();
    }
  }

  void votePost(DocumentSnapshot post, int vote) {
    // Check if the document exists before trying to update it.
    if (post.exists) {
      postsCollection.doc(post.id).update({
        'votes': (post['votes'] as int? ?? 0) + vote,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reddit Clone'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                      labelText: 'Title', border: OutlineInputBorder()),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: contentController,
                  decoration: InputDecoration(
                      labelText: 'Content', border: OutlineInputBorder()),
                ),
                SizedBox(height: 8),
                ElevatedButton(
                  onPressed: addPost,
                  child: Text('Add Post'),
                ),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: postsCollection
                  .orderBy('votes', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Something went wrong!'));
                }
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }
                final posts = snapshot.data!.docs;
                return ListView.builder(
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return Card(
                      margin: EdgeInsets.all(8),
                      child: ListTile(
                        title: Text(post['title']),
                        subtitle: Text(post['content']),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                                icon: Icon(Icons.arrow_upward),
                                onPressed: () => votePost(post, 1)),
                            Text((post['votes'] ?? 0).toString()),
                            IconButton(
                                icon: Icon(Icons.arrow_downward),
                                onPressed: () => votePost(post, -1)),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
