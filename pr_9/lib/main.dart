import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app/routes.dart';
import 'di/di.dart';
import 'models/nature_photo.dart';
import 'pages/detail/detail_page.dart';
import 'pages/home/bloc/home_bloc.dart';
import 'pages/home/bloc/home_event.dart';
import 'pages/home/home_page.dart';
import 'theme/app_theme.dart';
import 'theme/theme_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDI();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, mode) => MaterialApp(
          title: 'Моменты природы',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: mode,
          initialRoute: AppRoutes.home,
          routes: {
            AppRoutes.home: (_) => BlocProvider(
              create: (_) => getIt<HomeBloc>()..add(const LoadPhotos()),
              child: const HomePage(),
            ),
            AppRoutes.detail: (context) {
              final args = ModalRoute.of(context)!.settings.arguments;
              return DetailPage(photo: args as NaturePhoto);
            },
          },
        ),
      ),
    );
  }
}
