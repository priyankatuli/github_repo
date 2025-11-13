import 'package:dio/dio.dart';
import 'package:github_repo/model/repo_model.dart';

class ApiService {

  final Dio _dio = Dio(
      BaseOptions( baseUrl: 'https://api.github.com/'));

  Future<List<RepoModel>> fetchFlutterRepos({
    required String query,
    required int page,
    required int perPage
  }) async {
    final response = await _dio.get(
      'search/repositories',
      queryParameters: {
        'q': query,
        'page' : page,
        'per_Page' : perPage
      }, //user input pass korbe

    );
    if (response.statusCode == 200) {
      final List items = response.data['items'];
      return items.map((json) => RepoModel.fromJson(json)).toList();  //convert json object to dart object
    } else {
      throw Exception('Failed to fetch repositories');
    }
  }

}
