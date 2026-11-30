
import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import '../services/movie_service.dart';

class MovieProvider extends ChangeNotifier {

  final MovieService _movieService = MovieService();

  // Original movie list
  List<Movie> _movies = [];

  // Loading state
  bool _isLoading = false;

  // Error message
  String _errorMessage = '';

  // Search query
  String _searchQuery = '';

  // Sorting option
  String _sortBy = 'Popularity';

  // Getters
  bool get isLoading => _isLoading;

  String get errorMessage => _errorMessage;

  String get sortBy => _sortBy;

  // Fetch movies from API
  Future<void> fetchMovies() async {

    _isLoading = true;
    _errorMessage = '';

    notifyListeners();

    try {

      _movies = await _movieService.getPopularMovies();

    } catch (e) {

      _errorMessage = e.toString();

    }

    _isLoading = false;

    notifyListeners();
  }

  // Search movies
  void searchMovies(String query) {

    _searchQuery = query.toLowerCase();

    notifyListeners();
  }

  // Change sorting
  void changeSorting(String value) {

    _sortBy = value;

    notifyListeners();
  }

  // Filter and sort movies
  List<Movie> get filteredMovies {

    List<Movie> result = _movies.where((movie) {

      return movie.title
          .toLowerCase()
          .contains(_searchQuery);

    }).toList();

    // Sorting
    if (_sortBy == 'Popularity') {

      result.sort((a, b) =>
          b.popularity.compareTo(a.popularity));

    } else if (_sortBy == 'Rating') {

      result.sort((a, b) =>
          b.rating.compareTo(a.rating));

    } else if (_sortBy == 'Title') {

      result.sort((a, b) =>
          a.title.compareTo(b.title));

    } else if (_sortBy == 'Release Date') {

      result.sort((a, b) =>
          b.releaseDate.compareTo(a.releaseDate));
    }

    return result;
  }
}
