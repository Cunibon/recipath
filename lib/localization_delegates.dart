// ignore_for_file: deprecated_member_use
import 'package:flutter_localizations/flutter_localizations.dart'
    as flutter_l10n;
import 'package:material_ui/material_ui.dart';
import 'package:recipath/l10n/app_localizations.dart';

const List<LocalizationsDelegate<dynamic>> appLocalizationsDelegates = [
  ...AppLocalizations.localizationsDelegates,
  flutter_l10n.GlobalMaterialLocalizations.delegate,
  flutter_l10n.GlobalCupertinoLocalizations.delegate,
];
