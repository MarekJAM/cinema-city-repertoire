import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/saved_film.dart';

@lazySingleton
class WatchlistStorage {
  WatchlistStorage(this._preferences);

  static const _key = 'watchlist';
  final SharedPreferences _preferences;

  Map<String, SavedFilm> read() {
    final stored = _preferences.get(_key);
    if (stored is! String) return {};

    try {
      final decoded = jsonDecode(stored);
      if (decoded is! List) return {};

      final films = <String, SavedFilm>{};
      for (final entry in decoded) {
        final film = SavedFilm.fromJson(entry);
        if (film != null) films[film.id] = film;
      }
      return films;
    } on FormatException {
      return {};
    }
  }

  Future<void> write(Iterable<SavedFilm> films) async {
    final saved = await _preferences.setString(
      _key,
      jsonEncode([for (final film in films) film.toJson()]),
    );
    if (!saved) throw Exception('Could not write watchlist preferences');
  }
}
