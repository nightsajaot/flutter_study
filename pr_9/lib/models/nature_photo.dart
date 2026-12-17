/// Неизменяемая модель пейзажа, не зависящая от Flutter.
class NaturePhoto {
  const NaturePhoto({
    required this.id,
    required this.asset,
    required this.title,
    required this.category,
    required this.shortDescription,
    required this.fullDescription,
  });

  final String id;
  final String asset;
  final String title;
  final String category;
  final String shortDescription;
  final String fullDescription;
}
