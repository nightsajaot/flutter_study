import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../di/di.dart';
import '../models/nature_photo.dart';
import '../pages/detail/detail_page.dart';
import '../pages/home/bloc/home_bloc.dart';
import '../pages/home/bloc/home_event.dart';
import '../pages/home/home_page.dart';
import 'routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Моменты природы',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF31594B)),
        scaffoldBackgroundColor: const Color(0xFFF5F4EE),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF5F4EE),
          foregroundColor: Color(0xFF203B32),
        ),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (_) => BlocProvider(
          create: (_) => getIt<HomeBloc>()..add(const LoadPhotos()),
          child: const HomePage(),
        ),
      },
      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.detail &&
            settings.arguments is NaturePhoto) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) =>
                DetailPage(photo: settings.arguments! as NaturePhoto),
          );
        }
        return null;
      },
      onUnknownRoute: (_) => MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Страница не найдена')),
          body: const Center(child: Text('Вернитесь к фотоколлекции.')),
        ),
      ),
    );
  }
}
