import 'package:flutter/services.dart';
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
      icon: _BookmarkIcon(key: ValueKey(film.id), saved: saved),
      onPressed: () async {
        final cubit = context.read<WatchlistCubit>();
        if (saved) {
          cubit.removeFilm(film.id);
        } else {
          await cubit.saveFilm(film);
          if (context.mounted && cubit.state.films.containsKey(film.id)) {
            await HapticFeedback.lightImpact();
          }
        }
      },
    );
  }
}

class _BookmarkIcon extends StatelessWidget {
  const _BookmarkIcon({super.key, required this.saved});

  final bool saved;

  static final _scale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.92), weight: 20),
    TweenSequenceItem(tween: Tween(begin: 0.92, end: 1.16), weight: 40),
    TweenSequenceItem(tween: Tween(begin: 1.16, end: 1.0), weight: 40),
  ]);

  @override
  Widget build(BuildContext context) {
    final target = saved ? 1.0 : 0.0;
    final accent = Theme.of(context).colorScheme.primary;
    final outline = IconTheme.of(context).color;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: target, end: target),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : Duration(milliseconds: saved ? 360 : 220),
      curve: Curves.easeInOut,
      builder: (_, progress, _) {
        if (progress == 0) return const Icon(Icons.bookmark_border_rounded);
        if (progress == 1) return Icon(Icons.bookmark_rounded, color: accent);
        return Transform.scale(
          scale: saved ? _scale.transform(progress) : 1,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Icon(
                Icons.bookmark_border_rounded,
                color: Color.lerp(outline, accent, progress),
              ),
              ClipRect(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  widthFactor: 1,
                  heightFactor: progress,
                  child: Icon(Icons.bookmark_rounded, color: accent),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
