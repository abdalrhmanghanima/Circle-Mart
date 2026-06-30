class PaymentMethodModel {
  final String id;       // للتحديد في الواجهة
  final String apiValue; // اللي هيتبعت للـ API
  final String title;
  final String icon;

  const PaymentMethodModel({
    required this.id,
    required this.apiValue,
    required this.title,
    required this.icon,
  });
}