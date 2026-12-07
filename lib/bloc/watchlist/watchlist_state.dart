part of 'watchlist_cubit.dart';

class WatchlistState {
  const WatchlistState({
    required this.films,
    this.removedFilm,
    this.writeFailed = false,
  });

  final Map<String, SavedFilm> films;
  final SavedFilm? removedFilm;
  final bool writeFailed;
}
