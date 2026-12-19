import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';

import '../models/saved_film.dart';

@lazySingleton
class WatchlistStorage {
  WatchlistStorage(@Named('watchlistBox') this._box);

  final Box<SavedFilm> _box;

  Map<String, SavedFilm> read() => {
    for (final film in _box.values) film.id: film,
  };

  Future<void> saveFilm(SavedFilm film) => _box.put(film.id, film);

  Future<void> removeFilm(String id) => _box.delete(id);
}
