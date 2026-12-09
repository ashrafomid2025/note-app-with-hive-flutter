// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get homepageAppBar => 'یادداشت';

  @override
  String get homepageTitle => 'نوت ها';

  @override
  String get homepageDescription => 'نوت ها به اساس اولویت بندی';

  @override
  String get createNoteAppbar => 'یادداشت جدید';

  @override
  String get createNoteTitle => 'عنوان';

  @override
  String get createNoteContent => 'محتوا';

  @override
  String get createNoteButton => 'ذخیره';
}
