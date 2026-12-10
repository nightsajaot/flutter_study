import 'package:flutter/material.dart';

import '../photos.dart';
import '../widgets/gallery_navigation.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final photo = ModalRoute.of(context)!.settings.arguments as Photo;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(photo.title),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: AspectRatio(
                    aspectRatio: 16 / 10,
                    child: Image.asset(
                      photo.asset,
                      fit: BoxFit.cover,
                      semanticLabel: photo.title,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(photo.description, style: theme.textTheme.titleMedium),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: GalleryNavigation(
        selected: GalleryTab.home,
        onSelected: (tab) => Navigator.of(context).pop(tab),
      ),
    );
  }
}
