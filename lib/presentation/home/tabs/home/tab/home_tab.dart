import 'package:carousel_slider/carousel_slider.dart';
import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/core/utils/app_images.dart';
import 'package:circle_mart_app/data/mock_data/mock_data.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/select_city/city_provider.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/widgets/city_bottom_sheet.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/components/inputs/custom_text_form.dart';
import 'package:circle_mart_app/presentation/home/provider/bottom_nav_provider.dart';
import 'package:circle_mart_app/presentation/home/shared/widgets/custom_category_widget.dart';
import 'package:circle_mart_app/presentation/home/shared/widgets/custom_product_widget.dart';
import 'package:circle_mart_app/presentation/home/tabs/categories/provider/select_category/select_category_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/categories/provider/select_sub_category/select_sub_category_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/home/widgets/custom_home_row.dart';
import 'package:circle_mart_app/presentation/home/tabs/home/widgets/home_app_bar_widget.dart';
import 'package:circle_mart_app/presentation/products/screens/products_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
class HomeTab extends ConsumerStatefulWidget {
  const HomeTab({super.key});

  @override
  HomeTabState createState() => HomeTabState();
}

class HomeTabState extends ConsumerState<HomeTab> {
  final TextEditingController searchController = TextEditingController();
  final images = [AppImages.product, AppImages.product, AppImages.product];
  final categories = MockData.mockCategories;
  final products = MockData.mockProducts;
  @override
  Widget build(BuildContext context) {
    final selectedCity= ref.watch(selectedCityProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: HomeAppBarWidget(),
      body: Padding(
        padding: EdgeInsets.only(top: 8.r, bottom: 15.r),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.h),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () async {
                        final city = await showModalBottomSheet<String>(
                          context: context,
                          builder: (_) => const CityBottomSheet(),
                        );

                        if (city != null) {
                          ref.read(selectedCityProvider.notifier).state= city;
                        }
                      },
                      child: Container(
                        width: 111.w,
                        height: 54.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: AppColors.red,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            CustomSvgIcon(
                              assetName: AppIcons.pin,
                              width: 16.w,
                              height: 16.w,
                            ),
                            Text(
                              selectedCity == null ?
                                  AppTranslate.selectTheCity.tr():
                              selectedCity.toString(),
                              style: AppTextStyles()
                                  .normalText()
                                  .textColorNormal(AppColors.white),
                            ),
                            CustomSvgIcon(
                              assetName: AppIcons.arrowDownWhite,
                              width: 12.w,
                              height: 12.w,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: CustomTextFormField(
                        onChange: (value) {},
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
                  ],
                ),
              ),
              CarouselSlider(
                options: CarouselOptions(
                  height: 172.h,
                  enlargeCenterPage: true,
                  viewportFraction: 0.84,
                  autoPlay: true,
                ),
                items: images.map((image) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: Image.asset(
                      image,
                      fit: BoxFit.cover,
                      width: Dimens.width,
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 32.h),
              CustomHomeRow(
                text: AppTranslate.categories.tr(),
                onTap: () {
                  ref.read(bottomNavProvider.notifier).state = 1;
                },
              ),
              Padding(
                padding: EdgeInsetsDirectional.only(
                  start: 16.w,
                  end: 16.w,
                  top: 12.h,
                  bottom: 16.h,
                ),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: categories.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 5.w,
                    mainAxisSpacing: 4.h,
                    mainAxisExtent: 142.h,
                  ),
                  itemBuilder: (context, index) {
                    final items = categories[index];
                    return CustomCategoryWidget(
                      margin: EdgeInsets.all(0),
                      border: null,
                      textColor: AppColors.white,
                      imageColor: AppColors.backgroundGray,
                      imageHeight: 64.w,
                      imageWidth: 64.w,
                      category: items,
                      onTap: () {
                        ref.read(selectedCategoryProvider.notifier).state =
                            items;
                        ref
                            .read(selectedSubCategoryProvider.notifier)
                            .state = items.subCategories.isNotEmpty
                            ? items.subCategories.first
                            : null;
                        NavigatorHandler.push(ProductsScreen());
                      },
                    );
                  },
                ),
              ),
              CustomHomeRow(
                text: AppTranslate.latestProducts.tr(),
                onTap: () {},
              ),

              Padding(
                padding: EdgeInsetsDirectional.only(
                  start: 16.w,
                  end: 16.w,
                  top: 12.h,
                  bottom: 16.h,
                ),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: products.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8.w,
                    mainAxisSpacing: 12.h,
                    childAspectRatio: 0.87.h,
                  ),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return CustomProductCard(product: product);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
