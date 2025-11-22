import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movies_app/core/models/movie.dart';

class ApiService {
  static const String baseUrl = 'https://yts.mx/api/v2';

  Future<List<Movie>> searchMovies(
      String query, {
        String? genre,
        int? year,
        int? minimumRating,
      }) async {
    final queryParams = {
      'query_term': query,
      'limit': '20',
      if (genre != null) 'genre': genre,
      if (year != null) 'year': year.toString(),
      if (minimumRating != null) 'minimum_rating': minimumRating.toString(),
    };

    final uri = Uri.https('yts.mx', '/api/v2/list_movies.json', queryParams);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final moviesJson = decoded['data']['movies'] as List?;

      if (moviesJson == null) return [];

      return moviesJson.map((m) => Movie.fromJson(m)).toList();
    } else {
      throw Exception('Failed to fetch movies');
    }
  }
}
