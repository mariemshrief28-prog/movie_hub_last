class Movie {
  final int id;
  final String title;
  final String posterUrl;
  final String releaseDate;
  final double rating;
  final String overview;
  final List<String> genres;

  const Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.releaseDate,
    required this.rating,
    required this.overview,
    required this.genres,
  });

  int get releaseYear => int.tryParse(releaseDate.split('-').first) ?? 0;
}
