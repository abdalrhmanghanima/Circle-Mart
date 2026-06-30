class OrderCityEntity {
  final int id;
  final String title;
  final double deliveryCost;
  final int regionId;

  const OrderCityEntity({
    required this.id,
    required this.title,
    required this.deliveryCost,
    required this.regionId,
  });
}