class SliderEntity {
  final int id;
  final String image;
  final int? categoryId;
  final int? subCategoryId;

  const SliderEntity({
    required this.id,
    required this.image,
    this.categoryId,
    this.subCategoryId,
  });
}