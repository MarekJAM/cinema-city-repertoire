import 'package:cinema_city/UI/widgets/watchlist_action.dart';
import 'package:cinema_city/bloc/watchlist/watchlist_cubit.dart';
import 'package:cinema_city/data/models/models.dart';
import 'package:cinema_city/data/repositories/watchlist_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _Repository implements WatchlistRepository {
  final films = <String, SavedFilm>{};
  @override
  Map<String, SavedFilm> loadSavedFilms() => films;
  @override
  Future<void> saveFilm(SavedFilm film) async {
    films[film.id] = film;
  }

  @override
  Future<void> removeFilm(String id) async {
    films.remove(id);
  }
}

void main() {
  testWidgets('bookmark fills on save, drains on removal and refills on undo', (
    tester,
  ) async {
    final cubit = WatchlistCubit(_Repository());
    addTearDown(cubit.close);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BlocProvider.value(
            value: cubit,
            child: WatchlistButton(film: Film.mock),
          ),
        ),
      ),
    );
    final filled = find.byIcon(Icons.bookmark_rounded);
    final empty = find.byIcon(Icons.bookmark_border_rounded);
    expect(filled, findsNothing);
    await tester.tap(empty);
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 180));
    expect(filled, findsOneWidget);
    expect(empty, findsOneWidget);
    final clip = find
        .ancestor(of: filled, matching: find.byType(ClipRect))
        .first;
    expect(
      tester.getSize(clip).height,
      closeTo(tester.getSize(filled).height / 2, 1),
    );
    await tester.pumpAndSettle();
    expect(empty, findsNothing);
    await tester.tap(filled);
    await tester.pumpAndSettle();
    expect(filled, findsNothing);
    await cubit.restoreFilm(cubit.state.removedFilm!);
    await tester.pumpAndSettle();
    expect(filled, findsOneWidget);
  });
}
