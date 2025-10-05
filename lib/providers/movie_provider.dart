import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/tmdb_api_service.dart';

class MovieProvider with ChangeNotifier {
  // Movies lists
  List<Movie> _trendingMovies = [];
  List<Movie> _popularMovies = [];
  List<Movie> _topRatedMovies = [];
  List<Movie> _nowPlayingMovies = [];
  List<Movie> _upcomingMovies = [];
  List<Movie> _searchResults = [];

  // Loading states
  bool _isLoadingTrending = false;
  bool _isLoadingPopular = false;
  bool _isLoadingTopRated = false;
  bool _isLoadingNowPlaying = false;
  bool _isLoadingUpcoming = false;
  bool _isLoadingSearch = false;

  // Error states
  String? _trendingError;
  String? _popularError;
  String? _topRatedError;
  String? _nowPlayingError;
  String? _upcomingError;
  String? _searchError;

  // Pagination
  int _trendingPage = 1;
  int _popularPage = 1;
  int _topRatedPage = 1;
  int _nowPlayingPage = 1;
  int _upcomingPage = 1;
  int _searchPage = 1;

  bool _hasMoreTrending = true;
  bool _hasMorePopular = true;
  bool _hasMoreTopRated = true;
  bool _hasMoreNowPlaying = true;
  bool _hasMoreUpcoming = true;
  bool _hasMoreSearch = true;

  // Getters
  List<Movie> get trendingMovies => _trendingMovies;
  List<Movie> get popularMovies => _popularMovies;
  List<Movie> get topRatedMovies => _topRatedMovies;
  List<Movie> get nowPlayingMovies => _nowPlayingMovies;
  List<Movie> get upcomingMovies => _upcomingMovies;
  List<Movie> get searchResults => _searchResults;

  bool get isLoadingTrending => _isLoadingTrending;
  bool get isLoadingPopular => _isLoadingPopular;
  bool get isLoadingTopRated => _isLoadingTopRated;
  bool get isLoadingNowPlaying => _isLoadingNowPlaying;
  bool get isLoadingUpcoming => _isLoadingUpcoming;
  bool get isLoadingSearch => _isLoadingSearch;

  String? get trendingError => _trendingError;
  String? get popularError => _popularError;
  String? get topRatedError => _topRatedError;
  String? get nowPlayingError => _nowPlayingError;
  String? get upcomingError => _upcomingError;
  String? get searchError => _searchError;

  bool get hasMoreTrending => _hasMoreTrending;
  bool get hasMorePopular => _hasMorePopular;
  bool get hasMoreTopRated => _hasMoreTopRated;
  bool get hasMoreNowPlaying => _hasMoreNowPlaying;
  bool get hasMoreUpcoming => _hasMoreUpcoming;
  bool get hasMoreSearch => _hasMoreSearch;

  // Load trending movies
  Future<void> loadTrendingMovies({bool refresh = false}) async {
    if (refresh) {
      _trendingMovies.clear();
      _trendingPage = 1;
      _hasMoreTrending = true;
    }

    if (!_hasMoreTrending || _isLoadingTrending) return;

    _isLoadingTrending = true;
    _trendingError = null;
    notifyListeners();

    try {
      final response = await TMDBApiService.getTrendingMovies(page: _trendingPage);
      
      if (_trendingPage == 1) {
        _trendingMovies = response.results;
      } else {
        _trendingMovies.addAll(response.results);
      }

      _trendingPage++;
      _hasMoreTrending = _trendingPage <= response.totalPages;
    } catch (e) {
      _trendingError = e.toString();
    }

    _isLoadingTrending = false;
    notifyListeners();
  }

  // Load popular movies
  Future<void> loadPopularMovies({bool refresh = false}) async {
    if (refresh) {
      _popularMovies.clear();
      _popularPage = 1;
      _hasMorePopular = true;
    }

    if (!_hasMorePopular || _isLoadingPopular) return;

    _isLoadingPopular = true;
    _popularError = null;
    notifyListeners();

    try {
      final response = await TMDBApiService.getPopularMovies(page: _popularPage);
      
      if (_popularPage == 1) {
        _popularMovies = response.results;
      } else {
        _popularMovies.addAll(response.results);
      }

      _popularPage++;
      _hasMorePopular = _popularPage <= response.totalPages;
    } catch (e) {
      _popularError = e.toString();
    }

    _isLoadingPopular = false;
    notifyListeners();
  }

  // Load top rated movies
  Future<void> loadTopRatedMovies({bool refresh = false}) async {
    if (refresh) {
      _topRatedMovies.clear();
      _topRatedPage = 1;
      _hasMoreTopRated = true;
    }

    if (!_hasMoreTopRated || _isLoadingTopRated) return;

    _isLoadingTopRated = true;
    _topRatedError = null;
    notifyListeners();

    try {
      final response = await TMDBApiService.getTopRatedMovies(page: _topRatedPage);
      
      if (_topRatedPage == 1) {
        _topRatedMovies = response.results;
      } else {
        _topRatedMovies.addAll(response.results);
      }

      _topRatedPage++;
      _hasMoreTopRated = _topRatedPage <= response.totalPages;
    } catch (e) {
      _topRatedError = e.toString();
    }

    _isLoadingTopRated = false;
    notifyListeners();
  }

  // Load now playing movies
  Future<void> loadNowPlayingMovies({bool refresh = false}) async {
    if (refresh) {
      _nowPlayingMovies.clear();
      _nowPlayingPage = 1;
      _hasMoreNowPlaying = true;
    }

    if (!_hasMoreNowPlaying || _isLoadingNowPlaying) return;

    _isLoadingNowPlaying = true;
    _nowPlayingError = null;
    notifyListeners();

    try {
      final response = await TMDBApiService.getNowPlayingMovies(page: _nowPlayingPage);
      
      if (_nowPlayingPage == 1) {
        _nowPlayingMovies = response.results;
      } else {
        _nowPlayingMovies.addAll(response.results);
      }

      _nowPlayingPage++;
      _hasMoreNowPlaying = _nowPlayingPage <= response.totalPages;
    } catch (e) {
      _nowPlayingError = e.toString();
    }

    _isLoadingNowPlaying = false;
    notifyListeners();
  }

  // Load upcoming movies
  Future<void> loadUpcomingMovies({bool refresh = false}) async {
    if (refresh) {
      _upcomingMovies.clear();
      _upcomingPage = 1;
      _hasMoreUpcoming = true;
    }

    if (!_hasMoreUpcoming || _isLoadingUpcoming) return;

    _isLoadingUpcoming = true;
    _upcomingError = null;
    notifyListeners();

    try {
      final response = await TMDBApiService.getUpcomingMovies(page: _upcomingPage);
      
      if (_upcomingPage == 1) {
        _upcomingMovies = response.results;
      } else {
        _upcomingMovies.addAll(response.results);
      }

      _upcomingPage++;
      _hasMoreUpcoming = _upcomingPage <= response.totalPages;
    } catch (e) {
      _upcomingError = e.toString();
    }

    _isLoadingUpcoming = false;
    notifyListeners();
  }

  // Search movies
  Future<void> searchMovies(String query, {bool refresh = false}) async {
    if (query.isEmpty) {
      _searchResults.clear();
      notifyListeners();
      return;
    }

    if (refresh) {
      _searchResults.clear();
      _searchPage = 1;
      _hasMoreSearch = true;
    }

    if (!_hasMoreSearch || _isLoadingSearch) return;

    _isLoadingSearch = true;
    _searchError = null;
    notifyListeners();

    try {
      final response = await TMDBApiService.searchMovies(query, page: _searchPage);
      
      if (_searchPage == 1) {
        _searchResults = response.results;
      } else {
        _searchResults.addAll(response.results);
      }

      _searchPage++;
      _hasMoreSearch = _searchPage <= response.totalPages;
    } catch (e) {
      _searchError = e.toString();
    }

    _isLoadingSearch = false;
    notifyListeners();
  }

  // Clear search results
  void clearSearch() {
    _searchResults.clear();
    _searchPage = 1;
    _hasMoreSearch = true;
    _searchError = null;
    notifyListeners();
  }

  // Load all initial data
  Future<void> loadInitialData() async {
    await Future.wait([
      loadTrendingMovies(refresh: true),
      loadPopularMovies(refresh: true),
      loadTopRatedMovies(refresh: true),
      loadNowPlayingMovies(refresh: true),
      loadUpcomingMovies(refresh: true),
    ]);
  }
}