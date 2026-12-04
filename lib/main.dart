
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/views/home_view.dart';
import 'package:southsea_cinema/views/basket_view.dart';
import 'package:southsea_cinema/views/settings_view.dart';

const String prefThemeMode = 'theme_mode';

void main() {
  runApp(const SouthseaCinemaApp());
}

class SouthseaCinemaApp extends StatefulWidget {
  const SouthseaCinemaApp({super.key});

  @override
  State<SouthseaCinemaApp> createState() => _SouthseaCinemaAppState();
}

class _SouthseaCinemaAppState extends State<SouthseaCinemaApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final SharedPreferencesAsync prefs = SharedPreferencesAsync();
    final String? savedTheme = await prefs.getString(prefThemeMode);

    if (!mounted) return;

    setState(() {
      _themeMode = savedTheme == 'light'
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  Future<void> _changeTheme(ThemeMode themeMode) async {
    final SharedPreferencesAsync prefs = SharedPreferencesAsync();

    await prefs.setString(
      prefThemeMode,
      themeMode == ThemeMode.light ? 'light' : 'dark',
    );

    if (!mounted) return;

    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: cinemaLightBackground,
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.light,
          seedColor: cinemaBrand,
          primary: cinemaBrand,
          surface: cinemaLightSurface,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: cinemaLightSurface,
          iconTheme: IconThemeData(color: cinemaBrand),
          titleTextStyle: cinemaHeaderStyle.copyWith(
            color: cinemaFontDark,
          ),
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: cinemaBackground,
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: cinemaBrand,
          primary: cinemaBrand,
          surface: cinemaSurface,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: cinemaSurface,
          iconTheme: IconThemeData(color: cinemaBrand),
          titleTextStyle: cinemaHeaderStyle,
          elevation: 0,
        ),
      ),
      themeMode: _themeMode,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeView(),
        '/basket': (context) => const BasketView(),
        '/settings': (context) => SettingsView(
          themeMode: _themeMode,
          onThemeChanged: _changeTheme,
        ),
      },
    );
  }
}
