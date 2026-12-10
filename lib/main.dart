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

  // Must await openBox BEFORE runApp() if you use Hive.box() synchronously later
  await Hive.openBox<Note>('notes');

  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: Locale("fa"),
      supportedLocales: [Locale("en"), Locale("fa"), Locale("ps")],
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        final currentTheme = Theme.of(context);
        final locale = AppLocalizations.localeOf(context);
        final isEnglish = locale.languageCode == "en";
        return Theme(
          data: currentTheme.copyWith(
            textTheme: isEnglish
                ? GoogleFonts.inter()
                : GoogleFonts.vazirmatn(),
          ),

          child: child!,
        );
      },
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
