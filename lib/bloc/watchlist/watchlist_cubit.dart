import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/models.dart';
import '../../data/repositories/repositories.dart';

part 'watchlist_state.dart';

@injectable
class WatchlistCubit extends Cubit<WatchlistState> {
  WatchlistCubit(this._repository)
    : super(
        WatchlistState(films: Map.unmodifiable(_repository.loadSavedFilms())),
      );

  final WatchlistRepository _repository;
  Future<void> _pendingWrite = Future.value();

  Future<void> saveFilm(Film film) => _update(
    film.id,
    film: SavedFilm(
      id: film.id,
      title: film.name,
      addedAt: DateTime.now().toUtc(),
      posterUrl: film.posterLink,
    ),
  );

  Future<void> removeFilm(String id) => _update(id);
  Future<void> restoreFilm(SavedFilm film) => _update(film.id, film: film);

  Future<void> _update(String id, {SavedFilm? film}) {
    _pendingWrite = _pendingWrite.then((_) async {
      if (isClosed) return;
      final previous = state.films;
      final existing = previous[id];
      if ((existing != null) == (film != null)) return;

      try {
        if (film == null) {
          await _repository.removeFilm(id);
        } else {
          await _repository.saveFilm(film);
        }
      } catch (error, stackTrace) {
        if (isClosed) return;
        addError(error, stackTrace);
        emit(WatchlistState(films: previous, writeFailed: true));
        return;
      }
      if (isClosed) return;
      emit(
        WatchlistState(
          films: Map.unmodifiable(_repository.loadSavedFilms()),
          removedFilm: film == null ? existing : null,
        ),
      );
    });
    return _pendingWrite;
  }
}
