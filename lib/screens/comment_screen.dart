import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/comment_cubit.dart';
import '../cubit/comment_state.dart';

class CommentScreen extends StatelessWidget {
  const CommentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Comments"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<CommentCubit>().reset();
            },
          ),
        ],
      ),
      body: BlocBuilder<CommentCubit, CommentState>(
        builder: (context, state) {
          if (state is CommentInitial) {
            return Center(
              child: ElevatedButton(
                onPressed: () {
                  context.read<CommentCubit>().fetchComments();
                },
                child: const Text("Fetch Comments"),
              ),
            );
          }

          if (state is CommentLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CommentLoaded) {
            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: state.comments.length,
              itemBuilder: (context, index) {
                final item = state.comments[index];
                return _buildCommentCard(item);
              },
            );
          }

          if (state is CommentError) {
            return Center(child: Text(state.error));
          }

          return const Center(
            child: Text(
              "Something went wrong",
              style: TextStyle(color: Colors.red),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCommentCard(item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 22,
              child: Text(
                item.name[0].toUpperCase(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.email,
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Text(item.body, style: const TextStyle(fontSize: 14)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
