import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/custom_loading.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:circle_mart_app/presentation/favourites/provider/favourites_provider.dart';
import 'package:circle_mart_app/presentation/home/shared/widgets/custom_product_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavouritesScreen extends ConsumerWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isArabic = context.locale.languageCode == "ar";
    final favouritesState = ref.watch(favouritesProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        title: AppTranslate.favourites.tr(),
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      body: favouritesState.when(
        data: (data) {
          if (data.isEmpty) {
            return Center(child: Text(AppTranslate.thereIsNoProductsInWishList.tr()));
          }
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                start: 16.w,
                end: 16.w,
                top: 12.h,
                bottom: 16.h,
              ),
              child: Column(
                children: [
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: data.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8.w,
                      mainAxisSpacing: 12.h,
                      childAspectRatio: 0.87.h,
                    ),
                    itemBuilder: (context, index) {
                      final product = data[index];
                      return CustomProductCard(product: product);
                    },
                  ),
                ],
              ),
            ),
          );
        },
        error: (error, stack) {
          return Center(child: Text(error.toString()));
        },
        loading: () {
          return CustomLoading();
        },
      ),
    );
  }
}
