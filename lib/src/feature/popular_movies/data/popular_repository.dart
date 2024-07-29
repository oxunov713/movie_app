import 'dart:convert';

import '../../../common/constant/api_const.dart';
import '../../../common/model/movie_model.dart';
import '../../../common/service/api_service.dart';

abstract interface class IPopularRepository {
  Future<List<MovieModel>> getMovies(int page);
}

class PopularRepository implements IPopularRepository {
  const PopularRepository();

  @override
  Future<List<MovieModel>> getMovies(int page) async {
    final response = await ApiService.request(
      ApiConst.popularPath,
      authToken: "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI3ZDQ4NDBhY2Q5ZTE2ZWVjMGE4ZTM2OWVmYTZjYTc5MyIsIm5iZiI6MTcyMjI2NDAwNi4xMzQyOTUsInN1YiI6IjY2YTdhMDFjNzc5MTE0NzlkZDAyNzRkZiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.dVor_RRhHzWqlv2TmFjfA-9cGjZxvMhHmVxvdXU73yk",
      queryParameters: {
        ...ApiConst.pagination(page),
        ...ApiConst.regionQuery,
        ...ApiConst.apiKeyQuery,
      },
    );

    final json = const JsonDecoder().cast<String, Map<String, Object?>>().convert(response);

    final movies = List<Map<String, Object?>>.from(
      (json['results'] as List),
    ).map(MovieModel.fromJson).toList();

    return movies;
  }
}
