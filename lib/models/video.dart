class Video {
  final String iso6391;
  final String iso31661;
  final String name;
  final String key;
  final String site;
  final int size;
  final String type;
  final bool official;
  final String publishedAt;
  final String id;

  Video({
    required this.iso6391,
    required this.iso31661,
    required this.name,
    required this.key,
    required this.site,
    required this.size,
    required this.type,
    required this.official,
    required this.publishedAt,
    required this.id,
  });

  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      iso6391: json['iso_639_1'] ?? '',
      iso31661: json['iso_3166_1'] ?? '',
      name: json['name'] ?? '',
      key: json['key'] ?? '',
      site: json['site'] ?? '',
      size: json['size'] ?? 0,
      type: json['type'] ?? '',
      official: json['official'] ?? false,
      publishedAt: json['published_at'] ?? '',
      id: json['id'] ?? '',
    );
  }

  String get youtubeUrl {
    if (site.toLowerCase() == 'youtube') {
      return 'https://www.youtube.com/watch?v=$key';
    }
    return '';
  }

  String get youtubeThumbnail {
    if (site.toLowerCase() == 'youtube') {
      return 'https://img.youtube.com/vi/$key/hqdefault.jpg';
    }
    return '';
  }

  bool get isTrailer {
    return type.toLowerCase() == 'trailer';
  }

  bool get isTeaser {
    return type.toLowerCase() == 'teaser';
  }
}

class VideosResponse {
  final int id;
  final List<Video> results;

  VideosResponse({
    required this.id,
    required this.results,
  });

  factory VideosResponse.fromJson(Map<String, dynamic> json) {
    return VideosResponse(
      id: json['id'] ?? 0,
      results: (json['results'] as List<dynamic>?)
              ?.map((videoJson) => Video.fromJson(videoJson))
              .toList() ??
          [],
    );
  }

  List<Video> get trailers {
    return results.where((video) => video.isTrailer).toList();
  }

  List<Video> get teasers {
    return results.where((video) => video.isTeaser).toList();
  }

  List<Video> get youtubeVideos {
    return results.where((video) => video.site.toLowerCase() == 'youtube').toList();
  }
}