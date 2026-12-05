import 'package:flutter/material.dart';

import '../../models/nature_photo.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.photo});

  final NaturePhoto photo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('О пейзаже')),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: AspectRatio(
                      aspectRatio: 4 / 3,
                      child: Image.asset(
                        photo.asset,
                        fit: BoxFit.cover,
                        semanticLabel: photo.title,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    photo.category.toUpperCase(),
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 1.5,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    photo.title,
                    style: const TextStyle(
                      fontFamily: 'DejaVuSerif',
                      fontSize: 30,
                      color: Color(0xFF203B32),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    photo.shortDescription,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color(0xFF65716A),
                      height: 1.5,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(),
                  ),
                  Text(
                    photo.fullDescription,
                    style: const TextStyle(fontSize: 16, height: 1.65),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
