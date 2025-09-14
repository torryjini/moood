import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/repos/auth_repository.dart';
import '../repos/post_repository.dart';

class PostScreen extends ConsumerWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authRepositoryProvider).currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Posts"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authRepositoryProvider).logout(),
          ),
        ],
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            if (user != null) {
              await ref
                  .read(postRepositoryProvider)
                  .createPost(user.uid, "Hello Firestore!");
            }
          },
          child: const Text("Add Post"),
        ),
      ),
    );
  }
}

final postRepositoryProvider = Provider((ref) => PostRepository());
