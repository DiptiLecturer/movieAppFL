
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie_model.dart';

class MovieService {

  static const String baseUrl =
      "https://api.themoviedb.org/3";

  // Paste your API Read Access Token here
  static const String accessToken =
      "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI5ZDZkMGU3MjIyNjUzMjFmYjQ4ZmUwZjljN2QwNjIwZiIsIm5iZiI6MTc5NjAxNDUwMi41MTAwMDAyLCJzdWIiOiI2YjBkMDFhNjE4NTMwODkxMTllMmY3MjAiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.gNYrckvb8rzCB_fDRUcu1PNZEBQBhMZ5D2TTMW0cGZY";

  Future<List<Movie>> getPopularMovies() async {

    final url = Uri.parse(
        "$baseUrl/movie/popular"
    );

    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $accessToken",
        "accept": "application/json",
      },
    );

    if (response.statusCode == 200) {

      // JSON String to Dart Map
      final data = jsonDecode(response.body);

      // Extract movie list
      final List moviesJson = data['results'];

      // Convert JSON list into Movie objects
      return moviesJson.map((movie) {
        return Movie.fromJson(movie);
      }).toList();

    } else {
      throw Exception(
          "Failed to load movies: ${response.statusCode}"
      );
    }
  }
}
