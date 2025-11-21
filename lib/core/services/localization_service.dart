import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';

class LocalizationService {
  static Future<void> initialize() async {
    await EasyLocalization.ensureInitialized();
  }

  static List<Locale> get supportedLocales => [
        const Locale('tr'),
        const Locale('en'),
      ];

  static String get defaultLocale => AppConstants.defaultLocale;
  static String get fallbackLocale => AppConstants.fallbackLocale;
}

