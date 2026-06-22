class CategoryEntity {
  final int id;
  final String title;
  final String image;
  final String createdAt;
  final List<CategoryEntity> subCategories;

  const CategoryEntity({
    required this.id,
    required this.title,
    required this.image,
    required this.createdAt,
    this.subCategories = const [],
  });
}