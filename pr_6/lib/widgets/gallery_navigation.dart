import 'package:flutter/material.dart';

enum GalleryTab { home, profile }

class GalleryNavigation extends StatelessWidget {
  const GalleryNavigation({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final GalleryTab selected;
  final ValueChanged<GalleryTab> onSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selected.index,
      onDestinationSelected: (index) => onSelected(GalleryTab.values[index]),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Главная',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Профиль',
        ),
      ],
    );
  }
}
