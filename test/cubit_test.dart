import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:comments_cubit_app/cubit/comment_cubit.dart';
import 'package:comments_cubit_app/cubit/comment_state.dart';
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
  setUp(() async {
    final dir = Directory.systemTemp.createTempSync();

    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: HydratedStorageDirectory(dir.path),
    );
  });

  test('Cubit emits loading then loaded', () async {
    final cubit = CommentCubit(CommentRepository(TestApiService()));

    await cubit.clear();
    final future = expectLater(
      cubit.stream,
      emitsInOrder([isA<CommentLoading>(), isA<CommentLoaded>()]),
    );

    cubit.fetchComments();
    await future;
  });
}
