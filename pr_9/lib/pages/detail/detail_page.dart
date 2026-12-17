import 'package:flutter/material.dart';

import '../../models/nature_photo.dart';
import '../../theme/theme_toggle_action.dart';
import '../../widgets/photo_layout.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.photo});

  final NaturePhoto photo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('О пейзаже'),
        actions: const [ThemeToggleAction()],
      ),
      body: PhotoLayout(
        photo: photo,
        content: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  photo.category.toUpperCase(),
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 1.5,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  photo.title,
                  style: const TextStyle(
                    fontFamily: 'DejaVuSerif',
                    fontSize: 28,
                  ),
                ),
                const Divider(height: 28),
                Text(
                  photo.fullDescription,
                  style: const TextStyle(fontSize: 16, height: 1.4),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
