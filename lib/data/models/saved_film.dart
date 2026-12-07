final class SavedFilm {
  const SavedFilm({
    required this.id,
    required this.title,
    required this.addedAt,
    this.posterUrl,
  });

  final String id;
  final String title;
  final DateTime addedAt;
  final String? posterUrl;

  static SavedFilm? fromJson(Object? json) {
    if (json case {
      'filmId': final String id,
      'title': final String title,
      'addedAt': final String date,
    }) {
      final addedAt = DateTime.tryParse(date);
      if (id.isNotEmpty && addedAt != null) {
        final posterUrl = json['posterUrl'];
        return SavedFilm(
          id: id,
          title: title,
          addedAt: addedAt,
          posterUrl: posterUrl is String ? posterUrl : null,
        );
      }
    }
    return null;
  }

  Map<String, String> toJson() => {
    'filmId': id,
    'title': title,
    'addedAt': addedAt.toUtc().toIso8601String(),
    'posterUrl': ?posterUrl,
  };
}
