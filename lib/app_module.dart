// ignore_for_file: invalid_annotation_target

import 'package:dio/dio.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'cinema_city_interceptors.dart';
import 'data/models/saved_film.dart';
import 'filmweb_interceptors.dart';

@module
abstract class RegisterModule {
  @preResolve
  Future<SharedPreferences> get prefs async => await SharedPreferences.getInstance();

  @Named('dioCinemaCity')
  @lazySingleton
  Dio get dioCinemaCity => Dio(
        BaseOptions(
          baseUrl: 'https://www.cinema-city.pl/pl/data-api-service/v1/quickbook/10103',
        ),
      )..interceptors.addAll(cinemaCityInterceptors);

  @Named('dioFilmweb')
  @lazySingleton
  Dio get dioFilmweb => Dio(
        BaseOptions(
          baseUrl: 'https://www.filmweb.pl/api/v1',
        ),
      )..interceptors.addAll(filmwebInterceptors);

  @preResolve
  @Named('filtersBox')
  Future<Box> get filtersBox async => await Hive.openBox<dynamic>('filtersBox');

  @preResolve
  @Named('watchlistBox')
  Future<Box<SavedFilm>> get watchlistBox => Hive.openBox<SavedFilm>('watchlist');

  FlutterLocalNotificationsPlugin get localNotifications => FlutterLocalNotificationsPlugin();
}
