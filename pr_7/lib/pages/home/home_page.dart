import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/routes.dart';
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
          'ФОТОКОЛЛЕКЦИЯ',
          style: TextStyle(fontSize: 12, letterSpacing: 2),
        ),
        leading: const Icon(Icons.landscape_outlined),
        actions: [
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
    return SafeArea(
      top: false,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Моменты\nприроды',
                  style: TextStyle(
                    fontFamily: 'DejaVuSerif',
                    fontSize: 36,
                    height: 1.15,
                    color: Color(0xFF203B32),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Пять пейзажей. Маленькая пауза для вдохновения.',
                  style: TextStyle(color: Color(0xFF65716A), height: 1.5),
                ),
                const SizedBox(height: 24),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Semantics(
                    button: true,
                    label: '${photo.title}. Следующее изображение',
                    child: GestureDetector(
                      key: const Key('photoTapTarget'),
                      onTap: () => bloc.add(const NextPhoto()),
                      child: AspectRatio(
                        aspectRatio: 4 / 3,
                        child: Image.asset(
                          photo.asset,
                          fit: BoxFit.cover,
                          gaplessPlayback: true,
                          excludeFromSemantics: true,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        photo.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      '${state.selectedIndex + 1} / ${state.photos.length}',
                      key: const Key('photoCounter'),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  photo.shortDescription,
                  style: const TextStyle(color: Color(0xFF65716A), height: 1.5),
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
                      child: FilledButton.icon(
                        key: const Key('nextPhotoButton'),
                        onPressed: () => bloc.add(const NextPhoto()),
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text('Следующее изображение'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Center(
                  child: TextButton.icon(
                    key: const Key('detailButton'),
                    onPressed: () => Navigator.pushNamed(
                      context,
                      AppRoutes.detail,
                      arguments: photo,
                    ),
                    icon: const Icon(Icons.open_in_new, size: 18),
                    label: const Text('Подробнее о пейзаже'),
                  ),
                ),
                const SizedBox(height: 16),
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
                const SizedBox(height: 12),
                const Text(
                  'Нажмите на фото, чтобы сменить пейзаж',
                  style: TextStyle(fontSize: 12, color: Color(0xFF65716A)),
                ),
              ],
            ),
          ),
        ),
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
            FilledButton(onPressed: onPressed, child: Text(label!)),
          ],
        ],
      ),
    ),
  );
}
