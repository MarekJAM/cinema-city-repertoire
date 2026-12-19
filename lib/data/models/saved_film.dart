import 'package:hive_ce/hive.dart';

part 'saved_film.g.dart';

@HiveType(typeId: 3)
final class SavedFilm {
  const SavedFilm({
    required this.id,
    required this.title,
    required this.addedAt,
    this.posterUrl,
  });

  @HiveField(0)
  final String id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final DateTime addedAt;
  @HiveField(3)
  final String? posterUrl;
}
