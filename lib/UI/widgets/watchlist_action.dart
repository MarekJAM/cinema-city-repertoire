import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/blocs.dart';
import '../../data/models/models.dart';
import '../../i18n/strings.g.dart';
import 'snackbar.dart';

class WatchlistFeedback extends StatelessWidget {
  const WatchlistFeedback({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<WatchlistCubit, WatchlistState>(
      listenWhen: (_, state) => state.writeFailed || state.removedFilm != null,
      listener: (context, state) {
        if (state.writeFailed) {
          context.showSnackbar(t.watchlist.updateFailed, SnackbarType.error);
          return;
        }
        final removed = state.removedFilm;
        if (removed == null) return;

        final cubit = context.read<WatchlistCubit>();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            persist: false,
            content: Text(t.watchlist.removed),
            action: SnackBarAction(
              label: t.watchlist.undo,
              onPressed: () => cubit.restoreFilm(removed),
            ),
          ),
        );
      },
      child: child,
    );
  }
}

class WatchlistButton extends StatelessWidget {
  const WatchlistButton({super.key, required this.film});

  final Film film;

  @override
  Widget build(BuildContext context) {
    final saved = context.select(
      (WatchlistCubit cubit) => cubit.state.films.containsKey(film.id),
    );
    return IconButton(
      isSelected: saved,
      tooltip: saved ? t.watchlist.remove : t.watchlist.add,
      icon: const Icon(Icons.bookmark_border_rounded),
      selectedIcon: const Icon(Icons.bookmark_rounded),
      onPressed: () {
        final cubit = context.read<WatchlistCubit>();
        if (saved) {
          cubit.removeFilm(film.id);
        } else {
          cubit.saveFilm(film);
        }
      },
    );
  }
}
