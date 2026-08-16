import 'package:flutter/material.dart';
import '../data/mock_movies.dart';
import '../models/movie.dart';
import '../widgets/movie_card.dart';
import 'details_screen.dart';

enum SortOption { popularity, ratingHigh, newest, oldest }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedGenre = 'All';
  SortOption _sortOption = SortOption.popularity;

  List<String> get _genres {
    final set = <String>{'All'};
    for (final movie in mockMovies) {
      set.addAll(movie.genres);
    }
    return set.toList();
  }

  List<Movie> get _filteredMovies {
    var result = _selectedGenre == 'All'
        ? List<Movie>.from(mockMovies)
        : mockMovies.where((m) => m.genres.contains(_selectedGenre)).toList();

    switch (_sortOption) {
      case SortOption.ratingHigh:
        result.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case SortOption.newest:
        result.sort((a, b) => b.releaseDate.compareTo(a.releaseDate));
        break;
      case SortOption.oldest:
        result.sort((a, b) => a.releaseDate.compareTo(b.releaseDate));
        break;
      case SortOption.popularity:
        break;
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final movies = _filteredMovies;

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F14),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0F14),
        elevation: 0,
        title: const Text(
          'Movie Hub',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.3),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(
                'Popular Movies',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 42,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: _genres.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final genre = _genres[index];
                  final selected = genre == _selectedGenre;
                  return ChoiceChip(
                    label: Text(genre),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedGenre = genre),
                    backgroundColor: const Color(0xFF1C1C24),
                    selectedColor: const Color(0xFFE84545),
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : Colors.white70,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide.none,
                    ),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Align(
                alignment: Alignment.centerRight,
                child: DropdownButton<SortOption>(
                  value: _sortOption,
                  dropdownColor: const Color(0xFF1C1C24),
                  underline: const SizedBox.shrink(),
                  icon: const Icon(Icons.sort, color: Colors.white54, size: 18),
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  items: const [
                    DropdownMenuItem(
                      value: SortOption.popularity,
                      child: Text('Popularity'),
                    ),
                    DropdownMenuItem(
                      value: SortOption.ratingHigh,
                      child: Text('Top Rated'),
                    ),
                    DropdownMenuItem(
                      value: SortOption.newest,
                      child: Text('Newest'),
                    ),
                    DropdownMenuItem(
                      value: SortOption.oldest,
                      child: Text('Oldest'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) setState(() => _sortOption = value);
                  },
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.58,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final movie = movies[index];
                  return MovieCard(
                    movie: movie,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailsScreen(movie: movie),
                        ),
                      );
                    },
                  );
                },
                childCount: movies.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
