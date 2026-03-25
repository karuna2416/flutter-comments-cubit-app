import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://jsonplaceholder.typicode.com",
      headers: {"Accept": "application/json", "User-Agent": "Mozilla/5.0"},
    ),
  );

  Future<List> getComments() async {
    try {
      final response = await dio.get(
        "/comments",
        options: Options(validateStatus: (status) => true),
      );
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception("API failed");
      }
    } catch (e) {
      rethrow;
    }
  }
}
