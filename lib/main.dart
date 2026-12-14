import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:note_app_with_hive/l10n/app_localization.dart';
import 'package:note_app_with_hive/models/note.dart';
import 'package:note_app_with_hive/pages/home_page.dart';
import 'package:note_app_with_hive/provider/theme_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(NoteAdapter());
  await Hive.openBox<Note>('notes');

  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    Locale _locale = Locale("fa");
    void changeLanguage(String locale) {
      setState(() {
        _locale = Locale(locale);
      });
    }

    return MaterialApp(
      theme: themeProvider.themeData,
      locale: _locale,

      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (context, child) {
        final currentTheme = Theme.of(context);
        final locale = AppLocalizations.of(context)!.localeName;
        final isEnglish = locale == "en";

        return Theme(
          data: currentTheme.copyWith(
            textTheme: isEnglish
                ? GoogleFonts.interTextTheme(currentTheme.textTheme)
                : GoogleFonts.vazirmatnTextTheme(currentTheme.textTheme),
          ),
          child: child!,
        );
      },
      debugShowCheckedModeBanner: false,
      home: HomePage(changeLang: changeLanguage),
    );
  }
}
