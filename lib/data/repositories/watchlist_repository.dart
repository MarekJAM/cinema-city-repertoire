import 'package:injectable/injectable.dart';

import '../models/saved_film.dart';
import 'watchlist_storage.dart';

@lazySingleton
class WatchlistRepository {
  const WatchlistRepository(this._storage);

  final WatchlistStorage _storage;

  Map<String, SavedFilm> loadSavedFilms() => _storage.read();

  Future<void> saveFilms(Iterable<SavedFilm> films) => _storage.write(films);
}
