import 'package:flutter_test/flutter_test.dart';
import 'package:comments_cubit_app/models/comment_model.dart';

void main() {
  test('Model should convert JSON correctly', () {
    final json = {
      "id": 1,
      "name": "Karuna",
      "email": "karuna@gmail.com",
      "body": "Test",
    };

    final model = CommentModel.fromJson(json);

    expect(model.id, 1);
    expect(model.name, "Karuna");
    expect(model.email, "karuna@gmail.com");
  });
}
