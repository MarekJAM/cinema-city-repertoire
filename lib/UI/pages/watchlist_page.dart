import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../bloc/blocs.dart';
import '../../i18n/strings.g.dart';

class WatchlistPage extends StatelessWidget {
  const WatchlistPage({super.key});

  static Route<void> route() => MaterialPageRoute<void>(builder: (_) => const WatchlistPage());

  @override
  Widget build(BuildContext context) {
    final films = context.select((WatchlistCubit cubit) => cubit.state.films).values.toList()
      ..sort((a, b) => b.addedAt.compareTo(a.addedAt));

    return Scaffold(
      appBar: AppBar(title: Text(t.watchlist.title)),
      body: films.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(t.watchlist.empty, textAlign: TextAlign.center),
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.fromLTRB(8, 8, 8, 24 + MediaQuery.paddingOf(context).bottom),
              itemCount: films.length,
              itemBuilder: (_, index) {
                final film = films[index];
                final posterUrl = film.posterUrl;
                return Card(
                  key: ValueKey(film.id),
                  child: ListTile(
                    leading: posterUrl == null
                        ? const Icon(Icons.movie_outlined)
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: CachedNetworkImage(
                              imageUrl: posterUrl,
                              width: 32,
                              height: 48,
                              fit: BoxFit.cover,
                              errorWidget: (_, _, _) => const Icon(Icons.movie_outlined),
                            ),
                          ),
                    title: Text(film.title),
                    trailing: IconButton(
                      tooltip: t.watchlist.remove,
                      icon: const Icon(Icons.bookmark_remove_outlined),
                      onPressed: () => context.read<WatchlistCubit>().removeFilm(film.id),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
