import 'dart:io';

import 'package:cinema_city/bloc/watchlist/watchlist_cubit.dart';
import 'package:cinema_city/data/models/saved_film.dart';
import 'package:cinema_city/data/repositories/watchlist_repository.dart';
import 'package:cinema_city/data/repositories/watchlist_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

void main() {
  late Directory directory;
  final film = SavedFilm(id: '1', title: 'New', addedAt: DateTime.utc(2026));

  Future<WatchlistStorage> openStorage() async {
    final box = await Hive.openBox<SavedFilm>('watchlist');
    return WatchlistStorage(box);
  }

  setUpAll(() => Hive.registerAdapter(SavedFilmAdapter()));
  setUp(() async {
    directory = await Directory.systemTemp.createTemp('watchlist');
    Hive.init(directory.path);
  });
  tearDown(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('removing a film preserves other saved films after reopening', () async {
    final storage = await openStorage();
    await storage.saveFilm(film);
    await storage.saveFilm(
      SavedFilm(
        id: '2',
        title: 'Second',
        addedAt: DateTime.utc(2026, 3, 1, 10),
        posterUrl: 'poster',
      ),
    );
    await storage.removeFilm('1');
    await Hive.close();
    final saved = (await openStorage()).read();
    expect(saved.keys, ['2']);
    expect(saved['2']!.title, 'Second');
    expect(saved['2']!.posterUrl, 'poster');
    expect(saved['2']!.addedAt, DateTime.utc(2026, 3, 1, 10));
  });

  test('rapid save and removal followed by undo survives reopening', () async {
    final storage = await openStorage();
    final cubit = WatchlistCubit(WatchlistRepository(storage));
    addTearDown(cubit.close);
    await Future.wait([cubit.restoreFilm(film), cubit.removeFilm('1')]);
    expect(cubit.state.films, isEmpty);
    await cubit.restoreFilm(cubit.state.removedFilm!);
    await Hive.close();
    final restored = (await openStorage()).read()['1']!;
    expect(restored.addedAt, film.addedAt);
    expect(restored.posterUrl, isNull);
  });
}
