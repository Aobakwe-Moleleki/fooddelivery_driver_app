import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';

/// Cubit (not a full Bloc -- there's no complex event mapping here,
/// just "set theme" and "read persisted theme") that owns ThemeMode for
/// the whole app. Lives in core/ rather than features/settings because
/// MaterialApp itself needs it at the root, above any feature.
@lazySingleton
class ThemeCubit extends Cubit<ThemeMode> {
  final SharedPreferences _prefs;

  ThemeCubit(this._prefs) : super(_readPersisted(_prefs));

  static ThemeMode _readPersisted(SharedPreferences prefs) {
    final stored = prefs.getString(AppConstants.themeModeKey);
    switch (stored) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> setTheme(ThemeMode mode) async {
    emit(mode);
    await _prefs.setString(AppConstants.themeModeKey, mode.name);
  }

  Future<void> toggle() async {
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await setTheme(next);
  }
}
