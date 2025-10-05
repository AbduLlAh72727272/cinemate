import 'package:flutter/material.dart';
import '../models/movie_detail.dart';
import '../models/credits.dart';
import '../models/video.dart';
import '../models/movie.dart';
import '../services/tmdb_api_service.dart';

class MovieDetailProvider with ChangeNotifier {
  MovieDetail? _movieDetail;
  Credits? _credits;
  VideosResponse? _videos;
  List<Movie> _similarMovies = [];
  List<Movie> _recommendedMovies = [];

  bool _isLoadingDetail = false;
  bool _isLoadingCredits = false;
  bool _isLoadingVideos = false;
  bool _isLoadingSimilar = false;
  bool _isLoadingRecommendations = false;

  String? _detailError;
  String? _creditsError;
  String? _videosError;
  String? _similarError;
  String? _recommendationsError;

  // Getters
  MovieDetail? get movieDetail => _movieDetail;
  Credits? get credits => _credits;
  VideosResponse? get videos => _videos;
  List<Movie> get similarMovies => _similarMovies;
  List<Movie> get recommendedMovies => _recommendedMovies;

  bool get isLoadingDetail => _isLoadingDetail;
  bool get isLoadingCredits => _isLoadingCredits;
  bool get isLoadingVideos => _isLoadingVideos;
  bool get isLoadingSimilar => _isLoadingSimilar;
  bool get isLoadingRecommendations => _isLoadingRecommendations;

  String? get detailError => _detailError;
  String? get creditsError => _creditsError;
  String? get videosError => _videosError;
  String? get similarError => _similarError;
  String? get recommendationsError => _recommendationsError;

  bool get isLoading =>
      _isLoadingDetail ||
      _isLoadingCredits ||
      _isLoadingVideos ||
      _isLoadingSimilar ||
      _isLoadingRecommendations;

  // Load movie details
  Future<void> loadMovieDetail(int movieId) async {
    _isLoadingDetail = true;
    _detailError = null;
    notifyListeners();

    try {
      _movieDetail = await TMDBApiService.getMovieDetails(movieId);
    } catch (e) {
      _detailError = e.toString();
    }

    _isLoadingDetail = false;
    notifyListeners();
  }

  // Load movie credits
  Future<void> loadMovieCredits(int movieId) async {
    _isLoadingCredits = true;
    _creditsError = null;
    notifyListeners();

    try {
      _credits = await TMDBApiService.getMovieCredits(movieId);
    } catch (e) {
      _creditsError = e.toString();
    }

    _isLoadingCredits = false;
    notifyListeners();
  }

  // Load movie videos
  Future<void> loadMovieVideos(int movieId) async {
    _isLoadingVideos = true;
    _videosError = null;
    notifyListeners();

    try {
      _videos = await TMDBApiService.getMovieVideos(movieId);
    } catch (e) {
      _videosError = e.toString();
    }

    _isLoadingVideos = false;
    notifyListeners();
  }

  // Load similar movies
  Future<void> loadSimilarMovies(int movieId) async {
    _isLoadingSimilar = true;
    _similarError = null;
    notifyListeners();

    try {
      final response = await TMDBApiService.getSimilarMovies(movieId);
      _similarMovies = response.results;
    } catch (e) {
      _similarError = e.toString();
    }

    _isLoadingSimilar = false;
    notifyListeners();
  }

  // Load recommended movies
  Future<void> loadRecommendedMovies(int movieId) async {
    _isLoadingRecommendations = true;
    _recommendationsError = null;
    notifyListeners();

    try {
      final response = await TMDBApiService.getMovieRecommendations(movieId);
      _recommendedMovies = response.results;
    } catch (e) {
      _recommendationsError = e.toString();
    }

    _isLoadingRecommendations = false;
    notifyListeners();
  }

  // Load all movie details data
  Future<void> loadAllMovieData(int movieId) async {
    await Future.wait([
      loadMovieDetail(movieId),
      loadMovieCredits(movieId),
      loadMovieVideos(movieId),
      loadSimilarMovies(movieId),
      loadRecommendedMovies(movieId),
    ]);
  }

  // Clear data
  void clearData() {
    _movieDetail = null;
    _credits = null;
    _videos = null;
    _similarMovies.clear();
    _recommendedMovies.clear();
    
    _detailError = null;
    _creditsError = null;
    _videosError = null;
    _similarError = null;
    _recommendationsError = null;
    
    notifyListeners();
  }

  // Get main trailer
  Video? get mainTrailer {
    if (_videos == null) return null;
    
    final trailers = _videos!.trailers;
    if (trailers.isEmpty) return null;
    
    // Prefer official trailers
    final officialTrailers = trailers.where((video) => video.official).toList();
    if (officialTrailers.isNotEmpty) {
      return officialTrailers.first;
    }
    
    return trailers.first;
  }

  // Get main cast (first 10 members)
  List<Cast> get mainCast {
    if (_credits == null) return [];
    return _credits!.cast.take(10).toList();
  }

  // Get directors
  List<Crew> get directors {
    if (_credits == null) return [];
    return _credits!.directors;
  }

  // Get writers
  List<Crew> get writers {
    if (_credits == null) return [];
    return _credits!.writers;
  }
}