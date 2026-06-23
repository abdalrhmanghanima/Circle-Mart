import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/custom_loading.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/presentation/home/shared/widgets/custom_category_widget.dart';
import 'package:circle_mart_app/presentation/home/tabs/categories/provider/get_category_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/categories/provider/select_category/select_category_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/categories/provider/select_sub_category/select_sub_category_provider.dart';
import 'package:circle_mart_app/presentation/products/screens/products_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../components/custom_app_bar/custom_app_bar.dart';

class CategoriesTab extends ConsumerStatefulWidget {
  const CategoriesTab({super.key});

  @override
  CategoriesTabState createState() => CategoriesTabState();
}

class CategoriesTabState extends ConsumerState<CategoriesTab> {
  @override
  Widget build(BuildContext context) {
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final subCategories = selectedCategory?.subCategories ?? [];
    final categoriesState = ref.watch(getCategoriesProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        title: AppTranslate.categories.tr(),
        spacing: 15.w,
        showToolBar: true,
        showBackArrow: false,
      ),
      body: categoriesState.when(data: (data) {
        return Row(
          children: [
            Expanded(
              flex: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.backgroundGray,
                  borderRadius: BorderRadiusDirectional.only(
                    topEnd: Radius.circular(16),
                    bottomEnd: Radius.circular(16),
                  ),
                ),
                child: ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final category = data[index];
                    return CustomCategoryWidget(
                      onTap: () {
                        ref.read(selectedCategoryProvider.notifier).state =
                            category;
                      },
                      imageColor: selectedCategory?.id == category.id
                          ? AppColors.lightRed
                          : AppColors.backgroundGray,
                      textColor: selectedCategory?.id == category.id
                          ? AppColors.lightRed
                          : AppColors.backgroundGray,
                      border: Border.all(
                        color: selectedCategory?.id == category.id
                            ? AppColors.red
                            : AppColors.backgroundGray,
                        width: 1.5,
                      ),
                      category: category,
                    );
                  },
                ),
              ),
            ),
            subCategories.isNotEmpty
                ? Expanded(
              flex: 3,
              child: Container(
                decoration: BoxDecoration(color: AppColors.primary),
                child: Padding(
                  padding: EdgeInsets.only(top: 12.h),
                  child: ListView.builder(
                    itemCount: subCategories.length,
                    itemBuilder: (context, index) {
                      final subCategory = subCategories[index];
                      return InkWell(
                        onTap: () {
                          ref
                              .read(
                            selectedSubCategoryProvider.notifier,
                          )
                              .state =
                              subCategory;
                          NavigatorHandler.push(ProductsScreen());
                        },
                        child: Container(
                          width: Dimens.width,
                          height: 42.h,
                          margin: EdgeInsetsDirectional.only(
                            start: 16.w,
                            end: 16.w,
                            bottom: 8.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.backgroundGray,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(12.r),
                            child: Text(
                              subCategory.title,
                              textAlign: TextAlign.start,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles().normalText(
                                fontSize: 12.sp,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            )
                : Expanded(
              flex: 3,
              child: Center(child: Text("there is no subCategories")),
            ),
          ],
        );
      },
        error: (error, stack) {
        return Center(child: Text(error.toString()));
      },
        loading: () {
          return CustomLoading();
        },),
    );
  }
}
