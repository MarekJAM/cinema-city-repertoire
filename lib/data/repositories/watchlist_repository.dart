import 'package:injectable/injectable.dart';

import '../models/saved_film.dart';
import 'watchlist_storage.dart';

@lazySingleton
class WatchlistRepository {
  const WatchlistRepository(this._storage);

  final WatchlistStorage _storage;

  Map<String, SavedFilm> loadSavedFilms() => _storage.read();

  Future<void> saveFilm(SavedFilm film) => _storage.saveFilm(film);

  Future<void> removeFilm(String id) => _storage.removeFilm(id);
}
