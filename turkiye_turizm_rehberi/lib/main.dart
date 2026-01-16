import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TurizmRehberiApp());
}

// Simple logic to manage language state
class LocaleNotifier extends ValueNotifier<Locale> {
  LocaleNotifier() : super(const Locale('tr'));

  void changeLocale(Locale locale) {
    value = locale;
    _saveLocale(locale.languageCode);
  }

  Future<void> _saveLocale(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', code);
  }

  Future<void> loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final String? code = prefs.getString('language_code');
    if (code != null) {
      value = Locale(code);
    }
  }
}

final localeNotifier = LocaleNotifier();

class TurizmRehberiApp extends StatefulWidget {
  const TurizmRehberiApp({super.key});

  @override
  State<TurizmRehberiApp> createState() => _TurizmRehberiAppState();
}

class _TurizmRehberiAppState extends State<TurizmRehberiApp> {
  @override
  void initState() {
    super.initState();
    localeNotifier.loadLocale();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: localeNotifier,
      builder: (context, locale, child) {
        return MaterialApp(
          title: 'Turizm Rehberi',
          debugShowCheckedModeBanner: false,
          locale: locale,
          supportedLocales: const [Locale('tr', 'TR'), Locale('en', 'US')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF1E3A8A), // İstanbul mavi
              primary: const Color(0xFF1E3A8A),
            ),
            useMaterial3: true,
            fontFamily: 'Roboto',
            appBarTheme: const AppBarTheme(
              centerTitle: true,
              elevation: 0,
              backgroundColor: Color(0xFF1E3A8A),
              foregroundColor: Colors.white,
            ),
            cardTheme: CardThemeData(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          home: const SplashScreen(),
        );
      },
    );
  }
}
