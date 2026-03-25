import 'package:hydrated_bloc/hydrated_bloc.dart';
import '../models/comment_model.dart';
import '../repository/comment_repository.dart';
import 'comment_state.dart';

class CommentCubit extends HydratedCubit<CommentState> {
  final CommentRepository repository;

  CommentCubit(this.repository) : super(CommentInitial());

  void fetchComments() async {
    emit(CommentLoading());
    try {
      final data = await repository.fetchComments();
      emit(CommentLoaded(data));
    } catch (e) {
      emit(CommentError(e.toString()));
    }
  }

  void reset() async {
    await clear();
    emit(CommentInitial());
  }

  @override
  CommentState? fromJson(Map<String, dynamic> json) {
    try {
      final list = (json['data'] as List)
          .map((e) => CommentModel.fromJson(e))
          .toList();
      return CommentLoaded(list);
    } catch (_) {
      return CommentInitial();
    }
  }

  @override
  Map<String, dynamic>? toJson(CommentState state) {
    if (state is CommentLoaded) {
      return {"data": state.comments.map((e) => e.toJson()).toList()};
    }
    return null;
  }
}
