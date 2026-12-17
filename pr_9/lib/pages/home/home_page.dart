import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/routes.dart';
import '../../theme/theme_toggle_action.dart';
import '../../widgets/photo_layout.dart';
import 'bloc/home_bloc.dart';
import 'bloc/home_event.dart';
import 'bloc/home_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Моменты природы',
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontFamily: 'DejaVuSerif', fontSize: 20),
        ),
        leading: const Icon(Icons.landscape_outlined),
        actions: [
          const ThemeToggleAction(),
          IconButton(
            tooltip: 'Обновить коллекцию',
            onPressed: () => context.read<HomeBloc>().add(const LoadPhotos()),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) => switch (state) {
          HomeInitial() => _Message(
            icon: Icons.photo_library_outlined,
            text: 'Коллекция ещё не загружена',
            label: 'Показать фотографии',
            onPressed: () => context.read<HomeBloc>().add(const LoadPhotos()),
          ),
          HomeLoading() => const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 20),
                Text('Открываем фотоколлекцию…'),
              ],
            ),
          ),
          HomeError(:final message) => _Message(
            icon: Icons.error_outline,
            text: message,
            label: 'Повторить',
            onPressed: () => context.read<HomeBloc>().add(const LoadPhotos()),
          ),
          HomeLoaded(:final photos) when photos.isEmpty => const _Message(
            icon: Icons.photo_library_outlined,
            text: 'В коллекции пока нет фотографий',
          ),
          HomeLoaded() => _Gallery(state: state),
        },
      ),
    );
  }
}

class _Gallery extends StatelessWidget {
  const _Gallery({required this.state});

  final HomeLoaded state;

  @override
  Widget build(BuildContext context) {
    final photo = state.selectedPhoto;
    final bloc = context.read<HomeBloc>();
    final theme = Theme.of(context);
    return PhotoLayout(
      photo: photo,
      onNext: () => bloc.add(const NextPhoto()),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.landscape_outlined, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          photo.category.toUpperCase(),
                          style: TextStyle(
                            fontSize: 12,
                            letterSpacing: 1.2,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                      Text(
                        '${state.selectedIndex + 1} / ${state.photos.length}',
                        key: const Key('photoCounter'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    photo.title,
                    style: const TextStyle(
                      fontFamily: 'DejaVuSerif',
                      fontSize: 28,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    photo.shortDescription,
                    style: const TextStyle(fontSize: 16, height: 1.45),
                  ),
                  const SizedBox(height: 10),
                  TextButton.icon(
                    key: const Key('detailButton'),
                    onPressed: () => Navigator.pushNamed(
                      context,
                      AppRoutes.detail,
                      arguments: photo,
                    ),
                    icon: const Icon(Icons.menu_book_outlined, size: 18),
                    label: const Text('Подробнее о пейзаже'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              IconButton.filledTonal(
                tooltip: 'Предыдущее изображение',
                onPressed: () => bloc.add(const PreviousPhoto()),
                icon: const Icon(Icons.arrow_back),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  key: const Key('nextPhotoButton'),
                  onPressed: () => bloc.add(const NextPhoto()),
                  icon: const Icon(Icons.arrow_forward),
                  iconAlignment: IconAlignment.end,
                  label: const Text('Следующее фото'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'ВСЯ КОЛЛЕКЦИЯ',
            style: TextStyle(fontSize: 11, letterSpacing: 1.5),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 66,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: state.photos.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) => Semantics(
                selected: index == state.selectedIndex,
                child: Tooltip(
                  message: state.photos[index].title,
                  child: InkWell(
                    key: ValueKey('thumbnail-$index'),
                    onTap: () => bloc.add(SelectPhoto(index)),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: 66,
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          width: 2,
                          color: index == state.selectedIndex
                              ? Theme.of(context).colorScheme.primary
                              : Colors.transparent,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          state.photos[index].asset,
                          fit: BoxFit.cover,
                          semanticLabel: state.photos[index].title,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.icon,
    required this.text,
    this.label,
    this.onPressed,
  });

  final IconData icon;
  final String text;
  final String? label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 16),
          Text(text, textAlign: TextAlign.center),
          if (onPressed != null) ...[
            const SizedBox(height: 20),
            ElevatedButton(onPressed: onPressed, child: Text(label!)),
          ],
        ],
      ),
    ),
  );
}
