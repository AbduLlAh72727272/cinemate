import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:shimmer/shimmer.dart';
import '../providers/movie_provider.dart';
import '../models/movie.dart';
import '../widgets/movie_list_horizontal.dart';
import '../widgets/featured_movie_card.dart';
import 'movie_detail_screen.dart';
import 'categories/trending_movies_screen.dart';
import 'categories/popular_movies_screen.dart';
import 'categories/top_rated_movies_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieProvider>().loadInitialData();
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () => context.read<MovieProvider>().loadInitialData(),
        color: Theme.of(context).colorScheme.primary,
        child: CustomScrollView(
          slivers: [
            _buildAppBar(),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFeaturedMovies(),
                  const SizedBox(height: 24),
                  _buildTrendingSection(),
                  const SizedBox(height: 24),
                  _buildPopularSection(),
                  const SizedBox(height: 24),
                  _buildTopRatedSection(),
                  const SizedBox(height: 24),
                  _buildNowPlayingSection(),
                  const SizedBox(height: 24),
                  _buildUpcomingSection(),
                  const SizedBox(height: 100), // Bottom padding for navigation
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      floating: true,
      pinned: true,
      backgroundColor: Colors.transparent,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  Theme.of(context).colorScheme.secondary,
                ],
              ).createShader(bounds),
              child: const Text(
                'Cinemate',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const Text(
              'Discover amazing movies',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white70,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                Theme.of(context).colorScheme.secondary.withValues(alpha: 0.1),
                Colors.transparent,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedMovies() {
    return Consumer<MovieProvider>(
      builder: (context, provider, child) {
        if (provider.isLoadingTrending) {
          return _buildFeaturedShimmer();
        }

        if (provider.trendingMovies.isEmpty) {
          return const SizedBox.shrink();
        }

        final featuredMovies = provider.trendingMovies.take(5).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Featured Today',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),
            CarouselSlider.builder(
              itemCount: featuredMovies.length,
              itemBuilder: (context, index, realIndex) {
                final movie = featuredMovies[index];
                return GestureDetector(
                  onTap: () => _navigateToMovieDetail(movie),
                  child: FeaturedMovieCard(movie: movie),
                );
              },
              options: CarouselOptions(
                height: 400,
                viewportFraction: 0.85,
                enlargeCenterPage: true,
                enableInfiniteScroll: true,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 5),
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                autoPlayCurve: Curves.fastOutSlowIn,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildFeaturedShimmer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[800]!,
            highlightColor: Colors.grey[700]!,
            child: Container(
              width: 150,
              height: 28,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 400,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: 3,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Shimmer.fromColors(
                  baseColor: Colors.grey[800]!,
                  highlightColor: Colors.grey[700]!,
                  child: Container(
                    width: 300,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTrendingSection() {
    return Consumer<MovieProvider>(
      builder: (context, provider, child) {
        return MovieListHorizontal(
          title: 'Trending Now',
          movies: provider.trendingMovies,
          isLoading: provider.isLoadingTrending,
          onMovieTap: _navigateToMovieDetail,
          onSeeAllTap: () => _navigateToCategory('trending'),
        );
      },
    );
  }

  Widget _buildPopularSection() {
    return Consumer<MovieProvider>(
      builder: (context, provider, child) {
        return MovieListHorizontal(
          title: 'Popular Movies',
          movies: provider.popularMovies,
          isLoading: provider.isLoadingPopular,
          onMovieTap: _navigateToMovieDetail,
          onSeeAllTap: () => _navigateToCategory('popular'),
        );
      },
    );
  }

  Widget _buildTopRatedSection() {
    return Consumer<MovieProvider>(
      builder: (context, provider, child) {
        return MovieListHorizontal(
          title: 'Top Rated',
          movies: provider.topRatedMovies,
          isLoading: provider.isLoadingTopRated,
          onMovieTap: _navigateToMovieDetail,
          onSeeAllTap: () => _navigateToCategory('top_rated'),
        );
      },
    );
  }

  Widget _buildNowPlayingSection() {
    return Consumer<MovieProvider>(
      builder: (context, provider, child) {
        return MovieListHorizontal(
          title: 'Now Playing',
          movies: provider.nowPlayingMovies,
          isLoading: provider.isLoadingNowPlaying,
          onMovieTap: _navigateToMovieDetail,
          onSeeAllTap: () => _navigateToMovieList('Now Playing', provider.nowPlayingMovies),
        );
      },
    );
  }

  Widget _buildUpcomingSection() {
    return Consumer<MovieProvider>(
      builder: (context, provider, child) {
        return MovieListHorizontal(
          title: 'Coming Soon',
          movies: provider.upcomingMovies,
          isLoading: provider.isLoadingUpcoming,
          onMovieTap: _navigateToMovieDetail,
          onSeeAllTap: () => _navigateToMovieList('Upcoming Movies', provider.upcomingMovies),
        );
      },
    );
  }

  void _navigateToMovieDetail(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MovieDetailScreen(movie: movie),
      ),
    );
  }

  void _navigateToCategory(String category) {
    Widget screen;
    switch (category) {
      case 'trending':
        screen = const TrendingMoviesScreen();
        break;
      case 'popular':
        screen = const PopularMoviesScreen();
        break;
      case 'top_rated':
        screen = const TopRatedMoviesScreen();
        break;
      default:
        return;
    }
    
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  void _navigateToMovieList(String title, List<Movie> movies) {
    // Fallback for Now Playing and Upcoming sections
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Navigate to $title'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}