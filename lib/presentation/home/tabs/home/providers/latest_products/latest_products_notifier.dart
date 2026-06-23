import 'package:circle_mart_app/domain/home/products/use_case/get_products_use_case.dart';
import 'package:circle_mart_app/presentation/home/tabs/home/providers/products/products_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../domain/home/products/entity/product_entity.dart';

class LatestProductsNotifier
    extends AsyncNotifier<List<ProductEntity>> {
  @override
  Future<List<ProductEntity>> build() {
    return ref.read(getLatestProductsUseCaseProvider).call();
  }
}
final getLatestProductsUseCaseProvider = Provider<GetProductsUseCase>((ref){
  return GetProductsUseCase(ref.read(productRepositoryProvider));
});