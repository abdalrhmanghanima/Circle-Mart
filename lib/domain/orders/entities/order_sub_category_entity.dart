class OrderSubCategoryEntity {
  final int id;
  final String image;
  final String title;
  final List<OrderSubCategoryEntity> subCategories;
  final String createdAt;

  const OrderSubCategoryEntity({
    required this.id,
    required this.image,
    required this.title,
    required this.subCategories,
    required this.createdAt,
  });
}