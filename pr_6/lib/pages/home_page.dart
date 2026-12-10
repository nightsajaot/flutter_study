import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../photos.dart';
import '../routes.dart';
import '../widgets/gallery_navigation.dart';
import 'profile_page.dart';

class HomeArguments {
  const HomeArguments({required this.account, required this.onSave});

  final Account account;
  final ValueChanged<Account> onSave;
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  GalleryTab _selected = GalleryTab.home;
  Account? _updatedAccount;
  final _galleryScroll = ScrollController(keepScrollOffset: true);

  @override
  void dispose() {
    _galleryScroll.dispose();
    super.dispose();
  }

  void _select(GalleryTab tab) {
    if (tab != _selected) setState(() => _selected = tab);
  }

  Future<void> _openDetail(Photo photo) async {
    final tab = await Navigator.of(context)
        .pushNamed<GalleryTab>(Routes.detail, arguments: photo);
    if (mounted && tab != null) _select(tab);
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as HomeArguments;
    final navigationBar = GalleryNavigation(
      selected: _selected,
      onSelected: _select,
    );
    if (_selected == GalleryTab.profile) {
      return ProfilePage(
        account: _updatedAccount ?? args.account,
        onSave: (account) {
          _updatedAccount = account;
          args.onSave(account);
        },
        navigationBar: navigationBar,
      );
    }

    final theme = Theme.of(context);
    final platform = theme.platform;
    final hasExtraSpacing =
        kIsWeb ||
        platform == TargetPlatform.windows ||
        platform == TargetPlatform.macOS ||
        platform == TargetPlatform.linux;
    final gap = hasExtraSpacing ? 20.0 : 8.0;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Моменты природы'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 600;
                return ListView(
                  key: const PageStorageKey('gallery'),
                  controller: _galleryScroll,
                  padding: const EdgeInsets.all(20),
                  children: [
                    Text('Фотоколлекция', style: theme.textTheme.headlineSmall),
                    const SizedBox(height: 8),
                    const Text(
                      'Пять пейзажей. Маленькая пауза для вдохновения.',
                    ),
                    SizedBox(height: gap + 8),
                    SizedBox(
                      height: 126,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: photos.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final photo = photos[index];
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
                    SizedBox(height: gap + 12),
                    Text('Пейзажи', style: theme.textTheme.titleLarge),
                    const SizedBox(height: 8),
                    if (isWide)
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: gap,
                          mainAxisExtent:
                              76 * MediaQuery.textScalerOf(context).scale(1),
                        ),
                        itemCount: photos.length,
                        itemBuilder: (context, index) => _card(photos[index]),
                      )
                    else
                      for (final photo in photos)
                        Padding(
                          padding: EdgeInsets.only(bottom: gap),
                          child: _card(photo),
                        ),
                    SizedBox(height: gap),
                    const ListTile(
                      leading: Icon(Icons.person_outline),
                      title: Text('Скворцов Вадим Владиславович'),
                      subtitle: Text('ИКБО-63-23'),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
      bottomNavigationBar: navigationBar,
    );
  }

  Widget _card(Photo photo) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(photo.icon),
        title: Text(photo.title),
        subtitle: Text(photo.description, maxLines: 2),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _openDetail(photo),
      ),
    );
  }
}
