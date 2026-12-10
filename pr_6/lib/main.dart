import 'package:flutter/material.dart';

import 'pages/detail_page.dart';
import 'pages/home_page.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/profile_page.dart';
import 'pages/register_page.dart';
import 'photos.dart';
import 'routes.dart';
import 'widgets/gallery_navigation.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(16));

    return MaterialApp(
      title: 'Моменты природы',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF31594B)),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(backgroundColor: Colors.white),
        inputDecorationTheme: InputDecorationTheme(
          border: border,
          enabledBorder: border,
          focusedBorder: border.copyWith(
            borderSide: const BorderSide(width: 2),
          ),
          isDense: true,
          errorMaxLines: 2,
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: Colors.black),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            minimumSize: const Size(204, 46),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
      initialRoute: Routes.loading,
      routes: {
        Routes.loading: (_) => const LoadingPage(),
        Routes.login: (_) => const LoginPage(),
      },
      onGenerateRoute: (settings) {
        return switch (settings.name) {
          Routes.register => MaterialPageRoute<Account>(
            settings: settings,
            builder: (_) => const RegisterPage(),
          ),
          Routes.home when settings.arguments is HomeArguments =>
            MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => const HomePage(),
            ),
          Routes.detail when settings.arguments is Photo =>
            MaterialPageRoute<GalleryTab>(
              settings: settings,
              builder: (_) => const DetailPage(),
            ),
          _ => null,
        };
      },
    );
  }
}
