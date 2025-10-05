import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../providers/movie_detail_provider.dart';
import '../providers/favorites_provider.dart';
import '../models/movie.dart';
import '../models/video.dart';
import '../widgets/cast_card.dart';
import '../widgets/movie_card.dart';
import 'video_player_screen.dart';

class MovieDetailScreen extends StatefulWidget {
  final Movie movie;

  const MovieDetailScreen({
    super.key,
    required this.movie,
  });

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  late ScrollController _scrollController;
  bool _showAppBarTitle = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieDetailProvider>().loadAllMovieData(widget.movie.id);
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.offset > 200 && !_showAppBarTitle) {
      setState(() => _showAppBarTitle = true);
    } else if (_scrollController.offset <= 200 && _showAppBarTitle) {
      setState(() => _showAppBarTitle = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMovieHeader(),
                const SizedBox(height: 24),
                _buildOverview(),
                const SizedBox(height: 24),
                _buildTrailerSection(),
                const SizedBox(height: 24),
                _buildCastSection(),
                const SizedBox(height: 24),
                _buildSimilarMoviesSection(),
                const SizedBox(height: 24),
                _buildRecommendationsSection(),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 400,
      pinned: true,
      backgroundColor: Colors.transparent,
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Consumer<FavoritesProvider>(
            builder: (context, favProvider, child) {
              final isFavorite = favProvider.isFavorite(widget.movie.id);
              return IconButton(
                icon: FaIcon(
                  isFavorite ? FontAwesomeIcons.solidHeart : FontAwesomeIcons.heart,
                  color: isFavorite ? Colors.red : Colors.white,
                ),
                onPressed: () => favProvider.toggleFavorite(widget.movie),
              );
            },
          ),
        ),
      ],
      title: _showAppBarTitle
          ? Text(
              widget.movie.title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            )
          : null,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          children: [
            // Background Image
            Hero(
              tag: 'movie_poster_${widget.movie.id}',
              child: CachedNetworkImage(
                imageUrl: widget.movie.fullBackdropPath.isNotEmpty
                    ? widget.movie.fullBackdropPath
                    : widget.movie.fullPosterPath,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey[900],
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[900],
                  child: const Icon(Icons.movie, color: Colors.white54, size: 80),
                ),
              ),
            ),
            
            // Gradient Overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.7),
                  ],
                  stops: const [0.5, 1.0],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMovieHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            widget.movie.title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          
          // Release Date and Rating
          Row(
            children: [
              Text(
                widget.movie.formattedReleaseDate,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.white70,
                ),
              ),
              const SizedBox(width: 16),
              RatingBarIndicator(
                rating: widget.movie.voteAverage / 2,
                itemBuilder: (context, index) => Icon(
                  Icons.star,
                  color: Theme.of(context).colorScheme.secondary,
                ),
                itemCount: 5,
                itemSize: 16,
                unratedColor: Colors.grey[600],
              ),
              const SizedBox(width: 8),
              Text(
                widget.movie.ratingString,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Action Buttons
          Consumer2<FavoritesProvider, MovieDetailProvider>(
            builder: (context, favProvider, movieProvider, child) {
              return Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        final trailer = movieProvider.mainTrailer;
                        final videos = movieProvider.videos;
                        
                        if (trailer != null) {
                          _playTrailerInApp(trailer);
                        } else {
                          // Show more detailed error message
                          String message = 'No trailer available for this movie';
                          if (videos == null) {
                            message = 'Videos are still loading...';
                          } else if (videos.results.isEmpty) {
                            message = 'No videos found for this movie';
                          } else if (videos.trailers.isEmpty) {
                            message = 'No trailers found (${videos.results.length} videos available)';
                          }
                          
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(message),
                              backgroundColor: Colors.orange,
                              action: videos != null && videos.results.isNotEmpty ? 
                                SnackBarAction(
                                  label: 'Show All',
                                  textColor: Colors.white,
                                  onPressed: () => _showAllVideos(videos),
                                ) : null,
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('Play'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => favProvider.toggleWatchlist(widget.movie),
                      icon: Icon(
                        favProvider.isInWatchlist(widget.movie.id)
                            ? Icons.check
                            : Icons.add,
                      ),
                      label: Text(
                        favProvider.isInWatchlist(widget.movie.id)
                            ? 'In Watchlist'
                            : 'Watchlist',
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white54),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildOverview() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Overview',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.movie.overview.isNotEmpty
                ? widget.movie.overview
                : 'No overview available.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              height: 1.5,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrailerSection() {
    return Consumer<MovieDetailProvider>(
      builder: (context, provider, child) {
        final trailer = provider.mainTrailer;
        if (trailer == null) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Trailer',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GestureDetector(
                onTap: () => _playTrailerInApp(trailer),
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Stack(
                      children: [
                        CachedNetworkImage(
                          imageUrl: trailer.youtubeThumbnail,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                        Container(
                          color: Colors.black.withValues(alpha: 0.3),
                        ),
                        const Center(
                          child: Icon(
                            Icons.play_circle_filled,
                            color: Colors.white,
                            size: 60,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCastSection() {
    return Consumer<MovieDetailProvider>(
      builder: (context, provider, child) {
        if (provider.isLoadingCredits || provider.mainCast.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Cast',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 140,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: provider.mainCast.length,
                itemBuilder: (context, index) {
                  final castMember = provider.mainCast[index];
                  return CastCard(cast: castMember);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSimilarMoviesSection() {
    return Consumer<MovieDetailProvider>(
      builder: (context, provider, child) {
        if (provider.isLoadingSimilar || provider.similarMovies.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Similar Movies',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 260,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: provider.similarMovies.length,
                itemBuilder: (context, index) {
                  final movie = provider.similarMovies[index];
                  return MovieCard(
                    movie: movie,
                    onTap: () => _navigateToMovieDetail(movie),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildRecommendationsSection() {
    return Consumer<MovieDetailProvider>(
      builder: (context, provider, child) {
        if (provider.isLoadingRecommendations || provider.recommendedMovies.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Recommended',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 260,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: provider.recommendedMovies.length,
                itemBuilder: (context, index) {
                  final movie = provider.recommendedMovies[index];
                  return MovieCard(
                    movie: movie,
                    onTap: () => _navigateToMovieDetail(movie),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  void _playTrailerInApp(Video video) {
    final videoId = YoutubePlayer.convertUrlToId(video.youtubeUrl);
    if (videoId != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => VideoPlayerScreen(
            videoId: videoId,
            title: video.name,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to play this video'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showAllVideos(VideosResponse videos) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: Color(0xFF1A1A2E),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Text(
                    'All Videos',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: videos.results.length,
                itemBuilder: (context, index) {
                  final video = videos.results[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: video.site.toLowerCase() == 'youtube' 
                        ? const Icon(Icons.play_circle_filled, color: Colors.red)
                        : const Icon(Icons.video_library),
                      title: Text(
                        video.name,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      subtitle: Text('${video.type} • ${video.site}'),
                      trailing: video.official 
                        ? const Icon(Icons.verified, color: Colors.green, size: 16)
                        : null,
                      onTap: () {
                        Navigator.pop(context);
                        if (video.site.toLowerCase() == 'youtube') {
                          _playTrailerInApp(video);
                        }
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToMovieDetail(Movie movie) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => MovieDetailScreen(movie: movie),
      ),
    );
  }
}