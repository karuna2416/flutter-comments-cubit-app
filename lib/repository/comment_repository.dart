import '../models/comment_model.dart';
import '../services/api_service.dart';

class CommentRepository {
  final ApiService api;
  CommentRepository(this.api);
  Future<List<CommentModel>> fetchComments() async {
    final data = await api.getComments();
    return data.map((e) => CommentModel.fromJson(e)).toList();
  }
}
