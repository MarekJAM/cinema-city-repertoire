///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations

	/// en: 'Cinema City Repertoire'
	String get appName => 'Cinema City Repertoire';

	/// en: 'Cinema City'
	String get appBarTitlePart1 => 'Cinema City';

	/// en: 'Repertoire'
	String get appBarTitlePart2 => 'Repertoire';

	/// en: 'Refresh'
	String get refresh => 'Refresh';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Apply'
	String get apply => 'Apply';

	/// en: 'Reset'
	String get reset => 'Reset';

	/// en: 'Confirm'
	String get confirm => 'Confirm';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Display'
	String get display => 'Display';

	/// en: 'Buy ticket on website'
	String get buyTicket => 'Buy ticket on website';

	/// en: 'Schedule reminder'
	String get scheduleReminder => 'Schedule reminder';

	late final Translations$watchlist$en watchlist = Translations$watchlist$en._(_root);
	late final Translations$repertoire$en repertoire = Translations$repertoire$en._(_root);
	late final Translations$filmDetails$en filmDetails = Translations$filmDetails$en._(_root);
	late final Translations$filters$en filters = Translations$filters$en._(_root);
	late final Translations$cinemas$en cinemas = Translations$cinemas$en._(_root);
	late final Translations$reminders$en reminders = Translations$reminders$en._(_root);
	late final Translations$genres$en genres = Translations$genres$en._(_root);
	late final Translations$languageType$en languageType = Translations$languageType$en._(_root);
	late final Translations$seatplan$en seatplan = Translations$seatplan$en._(_root);
}

// Path: watchlist
class Translations$watchlist$en {
	Translations$watchlist$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Want to see'
	String get title => 'Want to see';

	/// en: 'Add to Want to see'
	String get add => 'Add to Want to see';

	/// en: 'Remove from Want to see'
	String get remove => 'Remove from Want to see';

	/// en: 'Save films from the repertoire to find them here.'
	String get empty => 'Save films from the repertoire to find them here.';

	/// en: 'Film removed'
	String get removed => 'Film removed';

	/// en: 'Undo'
	String get undo => 'Undo';

	/// en: 'Could not update your saved films.'
	String get updateFailed => 'Could not update your saved films.';
}

// Path: repertoire
class Translations$repertoire$en {
	Translations$repertoire$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No films to display. Pick another date or adjust filters.'
	String get noFilmsToDisplayPickAnotherDate => 'No films to display. Pick another date or adjust filters.';

	/// en: 'Pick a different date'
	String get pickDifferentDate => 'Pick a different date';

	/// en: 'Adjust filters'
	String get adjustFilters => 'Adjust filters';

	/// en: 'No films to display'
	String get noFilmsToDisplay => 'No films to display';

	/// en: 'Pick cinemas'
	String get pickCinemas => 'Pick cinemas';

	/// en: 'Failed to load data'
	String get failedToLoad => 'Failed to load data';
}

// Path: filmDetails
class Translations$filmDetails$en {
	Translations$filmDetails$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Premiere'
	String get premiere => 'Premiere';

	/// en: 'Film length'
	String get filmLength => 'Film length';

	/// en: '$val min'
	String filmLengthValue({required Object val}) => '${val} min';

	/// en: 'Title'
	String get filmTitle => 'Title';

	/// en: 'Genre'
	String get filmGenre => 'Genre';

	/// en: 'Cast'
	String get cast => 'Cast';

	/// en: 'Director'
	String get director => 'Director';

	/// en: 'Production'
	String get production => 'Production';

	/// en: 'Rating'
	String get rating => 'Rating';

	/// en: 'No data'
	String get ratingNoData => 'No data';

	/// en: 'Watch trailer'
	String get seeTrailer => 'Watch trailer';

	/// en: 'Failed to load film details'
	String get failedToLoad => 'Failed to load film details';

	/// en: 'Failed to load poster'
	String get posterError => 'Failed to load poster';
}

// Path: filters
class Translations$filters$en {
	Translations$filters$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Filters'
	String get name => 'Filters';

	/// en: 'Genre'
	String get genre => 'Genre';

	/// en: 'Type of session'
	String get typeOfShow => 'Type of session';

	/// en: 'No rating'
	String get noRating => 'No rating';

	/// en: 'Minimal rating'
	String get minimalRating => 'Minimal rating';

	/// en: 'Select all'
	String get selectAll => 'Select all';

	/// en: 'Unselect all'
	String get unselectAll => 'Unselect all';
}

// Path: cinemas
class Translations$cinemas$en {
	Translations$cinemas$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cinemas'
	String get name => 'Cinemas';

	/// en: 'Select cinemas'
	String get pickCinemas => 'Select cinemas';

	/// en: 'Saved as favorite'
	String get savedAsFavorite => 'Saved as favorite';

	/// en: 'Failed to load list of cinemas'
	String get failedToLoad => 'Failed to load list of cinemas';
}

// Path: reminders
class Translations$reminders$en {
	Translations$reminders$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Reminder - $time'
	String filmReminder({required Object time}) => 'Reminder - ${time}';

	/// en: 'Reminder scheduled'
	String get reminderScheduled => 'Reminder scheduled';

	/// en: 'Select reminder time'
	String get selectReminderTime => 'Select reminder time';
}

// Path: genres
class Translations$genres$en {
	Translations$genres$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Action'
	String get action => 'Action';

	/// en: 'Adventure'
	String get adventure => 'Adventure';

	/// en: 'Animation'
	String get animation => 'Animation';

	/// en: 'Bollywoood'
	String get bollywood => 'Bollywoood';

	/// en: 'Comedy'
	String get comedy => 'Comedy';

	/// en: 'Crime'
	String get crime => 'Crime';

	/// en: 'Documentary'
	String get documentary => 'Documentary';

	/// en: 'Drama'
	String get drama => 'Drama';

	/// en: 'Family'
	String get family => 'Family';

	/// en: 'Fantasy'
	String get fantasy => 'Fantasy';

	/// en: 'History'
	String get history => 'History';

	/// en: 'Horror'
	String get horror => 'Horror';

	/// en: 'Kids club'
	String get kidsClub => 'Kids club';

	/// en: 'Love'
	String get live => 'Love';

	/// en: 'Musical'
	String get musical => 'Musical';

	/// en: 'Romance'
	String get romance => 'Romance';

	/// en: 'Sci-fi'
	String get sciFi => 'Sci-fi';

	/// en: 'Sport'
	String get sport => 'Sport';

	/// en: 'Thriller'
	String get thriller => 'Thriller';

	/// en: 'War'
	String get war => 'War';

	/// en: 'Western'
	String get western => 'Western';

	/// en: 'Unspecified'
	String get unspecified => 'Unspecified';
}

// Path: languageType
class Translations$languageType$en {
	Translations$languageType$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'PL'
	String get original => 'PL';

	/// en: 'Subtitles'
	String get subtitles => 'Subtitles';

	/// en: 'Dubbing'
	String get dubbing => 'Dubbing';
}

// Path: seatplan
class Translations$seatplan$en {
	Translations$seatplan$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Available seats'
	String get availableSeats => 'Available seats';

	/// en: 'Ticketing finished'
	String get ticketingFinished => 'Ticketing finished';

	/// en: 'No info about available seats'
	String get failedToLoad => 'No info about available seats';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'appName' => 'Cinema City Repertoire',
			'appBarTitlePart1' => 'Cinema City',
			'appBarTitlePart2' => 'Repertoire',
			'refresh' => 'Refresh',
			'back' => 'Back',
			'apply' => 'Apply',
			'reset' => 'Reset',
			'confirm' => 'Confirm',
			'save' => 'Save',
			'display' => 'Display',
			'buyTicket' => 'Buy ticket on website',
			'scheduleReminder' => 'Schedule reminder',
			'watchlist.title' => 'Want to see',
			'watchlist.add' => 'Add to Want to see',
			'watchlist.remove' => 'Remove from Want to see',
			'watchlist.empty' => 'Save films from the repertoire to find them here.',
			'watchlist.removed' => 'Film removed',
			'watchlist.undo' => 'Undo',
			'watchlist.updateFailed' => 'Could not update your saved films.',
			'repertoire.noFilmsToDisplayPickAnotherDate' => 'No films to display. Pick another date or adjust filters.',
			'repertoire.pickDifferentDate' => 'Pick a different date',
			'repertoire.adjustFilters' => 'Adjust filters',
			'repertoire.noFilmsToDisplay' => 'No films to display',
			'repertoire.pickCinemas' => 'Pick cinemas',
			'repertoire.failedToLoad' => 'Failed to load data',
			'filmDetails.premiere' => 'Premiere',
			'filmDetails.filmLength' => 'Film length',
			'filmDetails.filmLengthValue' => ({required Object val}) => '${val} min',
			'filmDetails.filmTitle' => 'Title',
			'filmDetails.filmGenre' => 'Genre',
			'filmDetails.cast' => 'Cast',
			'filmDetails.director' => 'Director',
			'filmDetails.production' => 'Production',
			'filmDetails.rating' => 'Rating',
			'filmDetails.ratingNoData' => 'No data',
			'filmDetails.seeTrailer' => 'Watch trailer',
			'filmDetails.failedToLoad' => 'Failed to load film details',
			'filmDetails.posterError' => 'Failed to load poster',
			'filters.name' => 'Filters',
			'filters.genre' => 'Genre',
			'filters.typeOfShow' => 'Type of session',
			'filters.noRating' => 'No rating',
			'filters.minimalRating' => 'Minimal rating',
			'filters.selectAll' => 'Select all',
			'filters.unselectAll' => 'Unselect all',
			'cinemas.name' => 'Cinemas',
			'cinemas.pickCinemas' => 'Select cinemas',
			'cinemas.savedAsFavorite' => 'Saved as favorite',
			'cinemas.failedToLoad' => 'Failed to load list of cinemas',
			'reminders.filmReminder' => ({required Object time}) => 'Reminder - ${time}',
			'reminders.reminderScheduled' => 'Reminder scheduled',
			'reminders.selectReminderTime' => 'Select reminder time',
			'genres.action' => 'Action',
			'genres.adventure' => 'Adventure',
			'genres.animation' => 'Animation',
			'genres.bollywood' => 'Bollywoood',
			'genres.comedy' => 'Comedy',
			'genres.crime' => 'Crime',
			'genres.documentary' => 'Documentary',
			'genres.drama' => 'Drama',
			'genres.family' => 'Family',
			'genres.fantasy' => 'Fantasy',
			'genres.history' => 'History',
			'genres.horror' => 'Horror',
			'genres.kidsClub' => 'Kids club',
			'genres.live' => 'Love',
			'genres.musical' => 'Musical',
			'genres.romance' => 'Romance',
			'genres.sciFi' => 'Sci-fi',
			'genres.sport' => 'Sport',
			'genres.thriller' => 'Thriller',
			'genres.war' => 'War',
			'genres.western' => 'Western',
			'genres.unspecified' => 'Unspecified',
			'languageType.original' => 'PL',
			'languageType.subtitles' => 'Subtitles',
			'languageType.dubbing' => 'Dubbing',
			'seatplan.availableSeats' => 'Available seats',
			'seatplan.ticketingFinished' => 'Ticketing finished',
			'seatplan.failedToLoad' => 'No info about available seats',
			_ => null,
		};
	}
}
