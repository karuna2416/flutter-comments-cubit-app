import 'package:flutter_test/flutter_test.dart';
import 'package:comments_cubit_app/repository/comment_repository.dart';
import 'package:comments_cubit_app/services/api_service.dart';

class TestApiService extends ApiService {
  @override
  Future<List> getComments() async {
    return [
      {
        "id": 1,
        "name": "Test User",
        "email": "test@gmail.com",
        "body": "Hello",
      },
    ];
  }
}

void main() {
  test('Repository should return list of CommentModel', () async {
    final repo = CommentRepository(TestApiService());
    final result = await repo.fetchComments();
    expect(result.length, 1);
    expect(result.first.name, "Test User");
  });
}
