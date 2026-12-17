import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'theme_cubit.dart';

class ThemeToggleAction extends StatelessWidget {
  const ThemeToggleAction({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = context.watch<ThemeCubit>().state;
    final dark = mode == ThemeMode.dark;
    return IconButton(
      tooltip: dark ? 'Светлая тема' : 'Тёмная тема',
      icon: Icon(dark ? Icons.light_mode : Icons.dark_mode_outlined),
      onPressed: context.read<ThemeCubit>().toggleTheme,
    );
  }
}
