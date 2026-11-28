import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Моменты природы',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF31594B)),
        scaffoldBackgroundColor: const Color(0xFFF5F4EE),
      ),
      home: const NatureGallery(),
    );
  }
}

class NatureGallery extends StatelessWidget {
  const NatureGallery({super.key});

  static const _photos = [
    (
      asset: 'assets/images/lake.jpg',
      title: 'Горное озеро',
      description: 'Тихая вода, прохладный воздух и горы на горизонте.',
      icon: Icons.landscape_outlined,
    ),
    (
      asset: 'assets/images/forest.jpg',
      title: 'Зелёный лес',
      description: 'Солнечные лучи пробиваются сквозь густые кроны деревьев.',
      icon: Icons.forest_outlined,
    ),
    (
      asset: 'assets/images/desert.jpg',
      title: 'Скалы пустыни',
      description: 'Красные скалы и бескрайнее пространство пустыни.',
      icon: Icons.terrain_outlined,
    ),
    (
      asset: 'assets/images/ocean.jpg',
      title: 'Морской горизонт',
      description: 'Ритм волн и встреча двух оттенков синего.',
      icon: Icons.waves,
    ),
    (
      asset: 'assets/images/waterfall.jpg',
      title: 'Водопад',
      description: 'Поток воды среди скал и зелени.',
      icon: Icons.water_drop_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Моменты природы'),
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text('Фотоколлекция', style: textTheme.headlineSmall),
                const SizedBox(height: 8),
                const Text('Пять пейзажей. Маленькая пауза для вдохновения.'),
                const SizedBox(height: 16),
                SizedBox(
                  height: 126,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _photos.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final photo = _photos[index];
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          photo.asset,
                          width: 158,
                          fit: BoxFit.cover,
                          semanticLabel: photo.title,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
                Text('Пейзажи', style: textTheme.titleLarge),
                const SizedBox(height: 8),
                for (final photo in _photos)
                  Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      leading: Icon(photo.icon, color: colors.primary),
                      title: Text(photo.title),
                      subtitle: Text(photo.description),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        final messenger = ScaffoldMessenger.of(context);
                        messenger.removeCurrentSnackBar();
                        messenger.showSnackBar(
                          SnackBar(
                            content: Text('Выбрано: ${photo.title}'),
                            duration: const Duration(seconds: 3),
                          ),
                        );
                      },
                    ),
                  ),
                const ListTile(
                  leading: Icon(Icons.person_outline),
                  title: Text('Скворцов Вадим Владиславович'),
                  subtitle: Text('ИКБО-63-23'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
