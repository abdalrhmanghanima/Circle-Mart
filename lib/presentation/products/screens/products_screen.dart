import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/custom_loading.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/data/mock_data/app_categories.dart';
import 'package:circle_mart_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:circle_mart_app/presentation/components/custom_network_image/custom_network_image.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/home/shared/widgets/custom_product_widget.dart';
import 'package:circle_mart_app/presentation/home/tabs/categories/provider/get_category_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/categories/provider/select_category/select_category_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/home/providers/products/products_notifier.dart';
import 'package:circle_mart_app/presentation/home/tabs/home/providers/products/products_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../components/inputs/custom_text_form.dart';
import '../../home/tabs/categories/provider/select_sub_category/select_sub_category_provider.dart';

class ProductsScreen extends ConsumerStatefulWidget {
  const ProductsScreen({super.key});

  @override
  ProductsScreenState createState() => ProductsScreenState();
}

class ProductsScreenState extends ConsumerState<ProductsScreen> {
  final TextEditingController searchController = TextEditingController();
  final searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      searchFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    searchFocusNode.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == "ar";
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final selectedSubCategory = ref.watch(selectedSubCategoryProvider);
    final subCategories = selectedCategory?.subCategories ?? [];
    final productsState = ref.watch(productsProvider);
    final products = productsState.value ?? [];
    final filteredProducts = products.where((product) {
      if (selectedCategory == null || selectedCategory.id == -1) {
        return true;
      }
      if (selectedSubCategory != null) {
        return product.subCategoryId == selectedSubCategory.id;
      }
      return product.categoryId == selectedCategory.id;
    }).toList();
    final categoriesState = ref.watch(getCategoriesProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        title: (AppTranslate.products).tr(),
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      body: categoriesState.when(data: (data) {
        final categories = [
          AppCategories.all,
          ...data,
        ];
        return SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                child: CustomTextFormField(
                  onChange: (value) {
                    ref.read(productsProvider.notifier).search(value);
                  },
                  focusNode: searchFocusNode,
                  controller: searchController,
                  bgColor: AppColors.grayLight,
                  prefix: Padding(
                    padding: EdgeInsetsDirectional.only(end: 11.w),
                    child: CustomSvgIcon(
                      assetName: AppIcons.search,
                      width: 21.w,
                      height: 21.w,
                    ),
                  ),
                  hint: AppTranslate.specificProduct.tr(),
                ),
              ),
              Container(
                height: 56.h,
                width: Dimens.width,
                decoration: BoxDecoration(color: AppColors.lightRed),
                child: Padding(
                  padding: EdgeInsetsDirectional.only(start: 8.w, end: 8.w),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final item = categories[index];
                      return InkWell(
                        onTap: () {
                          ref.read(selectedCategoryProvider.notifier).state =
                              item;
                          ref
                              .read(selectedSubCategoryProvider.notifier)
                              .state = item.subCategories.isNotEmpty
                              ? item.subCategories.first
                              : null;
                        },
                        child: Container(
                          margin: EdgeInsetsDirectional.only(
                            start: 8.w,
                            bottom: 8.h,
                            top: 8.h,
                          ),
                          height: 40.h,
                          width: item.id == -1 ? 47.w : 129.w,
                          decoration: BoxDecoration(
                            color: selectedCategory?.id == item.id
                                ? AppColors.lightRed
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8.r),
                            border: selectedCategory?.id == item.id
                                ? Border.all(color: AppColors.red, width: 1.5)
                                : null,
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.only(
                              start: 12.w,
                              end: 12.w,
                            ),
                            child: Row(
                              children: [
                                if (item.id != -1)
                                  CustomNetworkImage(
                                    url: item.image,
                                    boxFit: BoxFit.contain,
                                    width: 24.w,
                                    height: 24.w,
                                  ),
                                Expanded(
                                  child: Text(
                                    item.title,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles()
                                        .normalText(fontSize: 12.sp)
                                        .textColorNormal(AppColors.black),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              subCategories.isNotEmpty
                  ? SizedBox(height: 8.h)
                  : SizedBox.shrink(),
              subCategories.isNotEmpty
                  ? Container(
                height: 42.h,
                width: Dimens.width,
                decoration: BoxDecoration(),
                child: Padding(
                  padding: EdgeInsetsDirectional.only(start: 8.w, end: 8.w),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: subCategories.length,
                    itemBuilder: (context, index) {
                      final item = subCategories[index];
                      return InkWell(
                        onTap: () {
                          ref
                              .read(
                            selectedSubCategoryProvider.notifier,
                          )
                              .state =
                              item;
                        },
                        child: Container(
                          margin: EdgeInsetsDirectional.only(start: 8.w),
                          height: 42.h,
                          width: 116.w,
                          decoration: BoxDecoration(
                            color: selectedSubCategory?.id == item.id
                                ? AppColors.red
                                : AppColors.backgroundGray,
                            borderRadius: BorderRadius.circular(8.r),
                            border: null,
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.only(
                              start: 12.w,
                              end: 12.w,
                            ),
                            child: Center(
                              child: Text(
                                item.title,
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles()
                                    .normalText(fontSize: 12.sp)
                                    .textColorNormal(
                                  selectedSubCategory?.id == item.id
                                      ? AppColors.white
                                      : AppColors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              )
                  : SizedBox.shrink(),
              productsState.when(data: (data) {
                return Padding(
                  padding: EdgeInsetsDirectional.only(
                    start: 16.w,
                    end: 16.w,
                    top: 12.h,
                    bottom: 16.h,
                  ),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredProducts.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8.w,
                      mainAxisSpacing: 12.h,
                      childAspectRatio: 0.87.h,
                    ),
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      return CustomProductCard(product: product);
                    },
                  ),
                );
              }, error: (error, stack) {
                return Center(child: Text(error.toString()));
              },
                loading: () {
                  return CustomLoading();
                },
              ),
            ],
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
