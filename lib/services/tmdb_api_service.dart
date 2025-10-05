import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';
import '../models/movie_detail.dart';
import '../models/credits.dart';
import '../models/video.dart';

class TMDBApiService {
  static const String _baseUrl = 'https://api.themoviedb.org/3';
  static const String _accessToken = 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI1MmFlYjQ2NjI2M2RhYmQ3YjNjZmE4OTEyYTk5OGE4MCIsIm5iZiI6MTc1OTY2NzI0Ny4xNjIsInN1YiI6IjY4ZTI2NDJmZjlhMGE3ZWU1YTM2ZTFhNyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.RFb0b_gHu53FaTQWyXIEJHGjQ92LccEeGeX7Spmc_9k';

  static Map<String, String> get _headers => {
        'Authorization': 'Bearer $_accessToken',
        'Content-Type': 'application/json',
      };

  // Get trending movies
  static Future<MovieResponse> getTrendingMovies({
    String timeWindow = 'day', // day or week
    int page = 1,
  }) async {
    final url = '$_baseUrl/trending/movie/$timeWindow?page=$page';
    final response = await http.get(Uri.parse(url), headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return MovieResponse.fromJson(json);
    } else {
      throw Exception('Failed to load trending movies: ${response.statusCode}');
    }
  }

  // Get popular movies
  static Future<MovieResponse> getPopularMovies({int page = 1}) async {
    final url = '$_baseUrl/movie/popular?page=$page';
    final response = await http.get(Uri.parse(url), headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return MovieResponse.fromJson(json);
    } else {
      throw Exception('Failed to load popular movies: ${response.statusCode}');
    }
  }

  // Get top rated movies
  static Future<MovieResponse> getTopRatedMovies({int page = 1}) async {
    final url = '$_baseUrl/movie/top_rated?page=$page';
    final response = await http.get(Uri.parse(url), headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return MovieResponse.fromJson(json);
    } else {
      throw Exception('Failed to load top rated movies: ${response.statusCode}');
    }
  }

  // Get now playing movies
  static Future<MovieResponse> getNowPlayingMovies({int page = 1}) async {
    final url = '$_baseUrl/movie/now_playing?page=$page';
    final response = await http.get(Uri.parse(url), headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return MovieResponse.fromJson(json);
    } else {
      throw Exception('Failed to load now playing movies: ${response.statusCode}');
    }
  }

  // Get upcoming movies
  static Future<MovieResponse> getUpcomingMovies({int page = 1}) async {
    final url = '$_baseUrl/movie/upcoming?page=$page';
    final response = await http.get(Uri.parse(url), headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return MovieResponse.fromJson(json);
    } else {
      throw Exception('Failed to load upcoming movies: ${response.statusCode}');
    }
  }

  // Get movie details
  static Future<MovieDetail> getMovieDetails(int movieId) async {
    final url = '$_baseUrl/movie/$movieId?append_to_response=credits,videos,similar,recommendations';
    final response = await http.get(Uri.parse(url), headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return MovieDetail.fromJson(json);
    } else {
      throw Exception('Failed to load movie details: ${response.statusCode}');
    }
  }

  // Get movie credits
  static Future<Credits> getMovieCredits(int movieId) async {
    final url = '$_baseUrl/movie/$movieId/credits';
    final response = await http.get(Uri.parse(url), headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return Credits.fromJson(json);
    } else {
      throw Exception('Failed to load movie credits: ${response.statusCode}');
    }
  }

  // Get movie videos
  static Future<VideosResponse> getMovieVideos(int movieId) async {
    final url = '$_baseUrl/movie/$movieId/videos';
    final response = await http.get(Uri.parse(url), headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return VideosResponse.fromJson(json);
    } else {
      throw Exception('Failed to load movie videos: ${response.statusCode}');
    }
  }

  // Get similar movies
  static Future<MovieResponse> getSimilarMovies(int movieId, {int page = 1}) async {
    final url = '$_baseUrl/movie/$movieId/similar?page=$page';
    final response = await http.get(Uri.parse(url), headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return MovieResponse.fromJson(json);
    } else {
      throw Exception('Failed to load similar movies: ${response.statusCode}');
    }
  }

  // Get movie recommendations
  static Future<MovieResponse> getMovieRecommendations(int movieId, {int page = 1}) async {
    final url = '$_baseUrl/movie/$movieId/recommendations?page=$page';
    final response = await http.get(Uri.parse(url), headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return MovieResponse.fromJson(json);
    } else {
      throw Exception('Failed to load movie recommendations: ${response.statusCode}');
    }
  }

  // Search movies
  static Future<MovieResponse> searchMovies(
    String query, {
    int page = 1,
    bool includeAdult = false,
    String? primaryReleaseYear,
    String? year,
  }) async {
    final queryParams = {
      'query': query,
      'page': page.toString(),
      'include_adult': includeAdult.toString(),
      if (primaryReleaseYear != null) 'primary_release_year': primaryReleaseYear,
      if (year != null) 'year': year,
    };

    final uri = Uri.parse('$_baseUrl/search/movie').replace(queryParameters: queryParams);
    final response = await http.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return MovieResponse.fromJson(json);
    } else {
      throw Exception('Failed to search movies: ${response.statusCode}');
    }
  }

  // Discover movies with filters
  static Future<MovieResponse> discoverMovies({
    int page = 1,
    String? sortBy,
    String? withGenres,
    String? withoutGenres,
    String? primaryReleaseYear,
    String? primaryReleaseDateGte,
    String? primaryReleaseDateLte,
    double? voteAverageGte,
    double? voteAverageLte,
    int? voteCountGte,
    int? withRuntimeGte,
    int? withRuntimeLte,
  }) async {
    final queryParams = <String, String>{
      'page': page.toString(),
      if (sortBy != null) 'sort_by': sortBy,
      if (withGenres != null) 'with_genres': withGenres,
      if (withoutGenres != null) 'without_genres': withoutGenres,
      if (primaryReleaseYear != null) 'primary_release_year': primaryReleaseYear,
      if (primaryReleaseDateGte != null) 'primary_release_date.gte': primaryReleaseDateGte,
      if (primaryReleaseDateLte != null) 'primary_release_date.lte': primaryReleaseDateLte,
      if (voteAverageGte != null) 'vote_average.gte': voteAverageGte.toString(),
      if (voteAverageLte != null) 'vote_average.lte': voteAverageLte.toString(),
      if (voteCountGte != null) 'vote_count.gte': voteCountGte.toString(),
      if (withRuntimeGte != null) 'with_runtime.gte': withRuntimeGte.toString(),
      if (withRuntimeLte != null) 'with_runtime.lte': withRuntimeLte.toString(),
    };

    final uri = Uri.parse('$_baseUrl/discover/movie').replace(queryParameters: queryParams);
    final response = await http.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return MovieResponse.fromJson(json);
    } else {
      throw Exception('Failed to discover movies: ${response.statusCode}');
    }
  }

  // Get movie genres
  static Future<List<Genre>> getMovieGenres() async {
    final url = '$_baseUrl/genre/movie/list';
    final response = await http.get(Uri.parse(url), headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final genresJson = json['genres'] as List<dynamic>;
      return genresJson.map((genreJson) => Genre.fromJson(genreJson)).toList();
    } else {
      throw Exception('Failed to load movie genres: ${response.statusCode}');
    }
  }
}