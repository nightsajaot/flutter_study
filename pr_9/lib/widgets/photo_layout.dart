import 'package:flutter/material.dart';

import '../models/nature_photo.dart';

class PhotoLayout extends StatelessWidget {
  const PhotoLayout({
    super.key,
    required this.photo,
    required this.content,
    this.onNext,
  });

  final NaturePhoto photo;
  final Widget content;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final image = ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Semantics(
        button: onNext != null,
        label: onNext == null
            ? photo.title
            : '${photo.title}. Следующее изображение',
        child: GestureDetector(
          key: const Key('photoTapTarget'),
          onTap: onNext,
          child: Image.asset(
            photo.asset,
            fit: BoxFit.cover,
            gaplessPlayback: true,
            excludeFromSemantics: true,
          ),
        ),
      ),
    );
    return SafeArea(
      top: false,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: LayoutBuilder(
            builder: (context, box) {
              if (box.maxWidth >= 800 && box.maxHeight >= 360) {
                return Padding(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(flex: 11, child: image),
                      const SizedBox(width: 24),
                      Expanded(
                        flex: 10,
                        child: Center(
                          child: SingleChildScrollView(child: content),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    AspectRatio(aspectRatio: 4 / 3, child: image),
                    const SizedBox(height: 20),
                    content,
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
