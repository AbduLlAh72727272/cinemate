import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/movie.dart';

class FavoritesProvider with ChangeNotifier {
  List<Movie> _favoriteMovies = [];
  List<Movie> _watchlistMovies = [];
  bool _isLoading = false;

  List<Movie> get favoriteMovies => _favoriteMovies;
  List<Movie> get watchlistMovies => _watchlistMovies;
  bool get isLoading => _isLoading;

  // Initialize and load saved data
  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    await _loadFavorites();
    await _loadWatchlist();

    _isLoading = false;
    notifyListeners();
  }

  // Check if movie is in favorites
  bool isFavorite(int movieId) {
    return _favoriteMovies.any((movie) => movie.id == movieId);
  }

  // Check if movie is in watchlist
  bool isInWatchlist(int movieId) {
    return _watchlistMovies.any((movie) => movie.id == movieId);
  }

  // Toggle favorite status
  Future<void> toggleFavorite(Movie movie) async {
    if (isFavorite(movie.id)) {
      _favoriteMovies.removeWhere((m) => m.id == movie.id);
    } else {
      _favoriteMovies.add(movie);
    }
    
    await _saveFavorites();
    notifyListeners();
  }

  // Toggle watchlist status
  Future<void> toggleWatchlist(Movie movie) async {
    if (isInWatchlist(movie.id)) {
      _watchlistMovies.removeWhere((m) => m.id == movie.id);
    } else {
      _watchlistMovies.add(movie);
    }
    
    await _saveWatchlist();
    notifyListeners();
  }

  // Remove from favorites
  Future<void> removeFromFavorites(int movieId) async {
    _favoriteMovies.removeWhere((movie) => movie.id == movieId);
    await _saveFavorites();
    notifyListeners();
  }

  // Remove from watchlist
  Future<void> removeFromWatchlist(int movieId) async {
    _watchlistMovies.removeWhere((movie) => movie.id == movieId);
    await _saveWatchlist();
    notifyListeners();
  }

  // Clear all favorites
  Future<void> clearFavorites() async {
    _favoriteMovies.clear();
    await _saveFavorites();
    notifyListeners();
  }

  // Clear all watchlist
  Future<void> clearWatchlist() async {
    _watchlistMovies.clear();
    await _saveWatchlist();
    notifyListeners();
  }

  // Private methods for persistence
  Future<void> _loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesJson = prefs.getString('favorite_movies');
      
      if (favoritesJson != null) {
        final List<dynamic> favoritesList = jsonDecode(favoritesJson);
        _favoriteMovies = favoritesList
            .map((movieJson) => Movie.fromJson(movieJson))
            .toList();
      }
    } catch (e) {
      debugPrint('Error loading favorites: $e');
    }
  }

  Future<void> _loadWatchlist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final watchlistJson = prefs.getString('watchlist_movies');
      
      if (watchlistJson != null) {
        final List<dynamic> watchlistList = jsonDecode(watchlistJson);
        _watchlistMovies = watchlistList
            .map((movieJson) => Movie.fromJson(movieJson))
            .toList();
      }
    } catch (e) {
      debugPrint('Error loading watchlist: $e');
    }
  }

  Future<void> _saveFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesJson = jsonEncode(
        _favoriteMovies.map((movie) => movie.toJson()).toList(),
      );
      await prefs.setString('favorite_movies', favoritesJson);
    } catch (e) {
      debugPrint('Error saving favorites: $e');
    }
  }

  Future<void> _saveWatchlist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final watchlistJson = jsonEncode(
        _watchlistMovies.map((movie) => movie.toJson()).toList(),
      );
      await prefs.setString('watchlist_movies', watchlistJson);
    } catch (e) {
      debugPrint('Error saving watchlist: $e');
    }
  }

  // Get statistics
  int get favoritesCount => _favoriteMovies.length;
  int get watchlistCount => _watchlistMovies.length;

  // Sort favorites by different criteria
  List<Movie> get favoritesByRating {
    final sorted = List<Movie>.from(_favoriteMovies);
    sorted.sort((a, b) => b.voteAverage.compareTo(a.voteAverage));
    return sorted;
  }

  List<Movie> get favoritesByDate {
    final sorted = List<Movie>.from(_favoriteMovies);
    sorted.sort((a, b) => b.releaseDate.compareTo(a.releaseDate));
    return sorted;
  }

  List<Movie> get favoritesByTitle {
    final sorted = List<Movie>.from(_favoriteMovies);
    sorted.sort((a, b) => a.title.compareTo(b.title));
    return sorted;
  }

  // Sort watchlist by different criteria
  List<Movie> get watchlistByRating {
    final sorted = List<Movie>.from(_watchlistMovies);
    sorted.sort((a, b) => b.voteAverage.compareTo(a.voteAverage));
    return sorted;
  }

  List<Movie> get watchlistByDate {
    final sorted = List<Movie>.from(_watchlistMovies);
    sorted.sort((a, b) => b.releaseDate.compareTo(a.releaseDate));
    return sorted;
  }

  List<Movie> get watchlistByTitle {
    final sorted = List<Movie>.from(_watchlistMovies);
    sorted.sort((a, b) => a.title.compareTo(b.title));
    return sorted;
  }
}