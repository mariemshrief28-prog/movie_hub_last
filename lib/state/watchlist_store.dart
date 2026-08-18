import 'package:flutter/foundation.dart';
import '../models/movie.dart';

class WatchlistStore extends ChangeNotifier {
  WatchlistStore._internal();
  static final WatchlistStore instance = WatchlistStore._internal();

  final Set<int> _movieIds = {};

  bool contains(int movieId) => _movieIds.contains(movieId);

  void toggle(Movie movie) {
    if (_movieIds.contains(movie.id)) {
      _movieIds.remove(movie.id);
    } else {
      _movieIds.add(movie.id);
    }
    notifyListeners();
  }

  List<int> get movieIds => _movieIds.toList();
}
