import 'package:carousel_slider/carousel_slider.dart';
import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/custom_loading.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/select_city/city_provider.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/widgets/city_bottom_sheet.dart';
import 'package:circle_mart_app/presentation/components/custom_network_image/custom_network_image.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/components/inputs/custom_text_form.dart';
import 'package:circle_mart_app/presentation/home/provider/bottom_nav_provider.dart';
import 'package:circle_mart_app/presentation/home/shared/widgets/custom_category_widget.dart';
import 'package:circle_mart_app/presentation/home/shared/widgets/custom_product_widget.dart';
import 'package:circle_mart_app/presentation/home/tabs/categories/provider/get_category_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/categories/provider/select_category/select_category_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/categories/provider/select_sub_category/select_sub_category_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/home/providers/latest_products/latest_products_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/home/providers/slider/slider_provider.dart';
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
  @override
  Widget build(BuildContext context) {
    final selectedCity = ref.watch(selectedCityProvider);
    final categoriesState = ref.watch(getCategoriesProvider);
    final sliderState = ref.watch(sliderProvider);
    final latestProductsState = ref.watch(latestProductsProvider);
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
                    Expanded(
                      flex: 2,
                      child: InkWell(
                        onTap: () async {
                          final city = await showCityBottomSheet(context);
                          if (city != null) {
                            ref.read(selectedCityProvider.notifier).state =
                                city;
                          }
                        },
                        child: Container(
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
                                selectedCity == null
                                    ? AppTranslate.selectTheCity.tr()
                                    : selectedCity.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles()
                                    .normalText(fontSize: 12.sp)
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
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      flex: 4,
                      child: CustomTextFormField(
                        onTap: () => NavigatorHandler.push(ProductsScreen()),
                        onChange: (value) {},
                        readOnly: true,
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
              sliderState.when(
                data: (data) {
                  return CarouselSlider(
                    options: CarouselOptions(
                      height: 172.h,
                      enlargeCenterPage: true,
                      viewportFraction: 0.84,
                      autoPlay: true,
                    ),
                    items: data.map((slider) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(16.r),
                        child: CustomNetworkImage(
                          url: slider.image,
                          boxFit: BoxFit.cover,
                          width: Dimens.width,
                        ),
                      );
                    }).toList(),
                  );
                },
                error: (error, stack) {
                  return Center(child: Text(error.toString()));
                },
                loading: () {
                  return CustomLoading();
                },
              ),
              SizedBox(height: 32.h),
              CustomHomeRow(
                text: AppTranslate.categories.tr(),
                onTap: () {
                  ref.read(selectedCategoryProvider.notifier).state = null;
                  ref.read(selectedSubCategoryProvider.notifier).state = null;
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
                child: categoriesState.when(
                  data: (data) {
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: data.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 5.w,
                        mainAxisSpacing: 4.h,
                        mainAxisExtent: 142.h,
                      ),
                      itemBuilder: (context, index) {
                        final categoryId = data[index].id;
                        final category = data.firstWhere(
                          (e) => e.id == categoryId,
                        );
                        final items = data[index];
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
                                category;
                            ref
                                .read(selectedSubCategoryProvider.notifier)
                                .state = items.subCategories.isNotEmpty
                                ? items.subCategories.first
                                : null;
                            NavigatorHandler.push(ProductsScreen());
                          },
                        );
                      },
                    );
                  },
                  error: (error, stack) {
                    return Center(child: Text(error.toString()));
                  },
                  loading: () {
                    return CustomLoading();
                  },
                ),
              ),
              CustomHomeRow(
                text: AppTranslate.latestProducts.tr(),
                onTap: () {
                  NavigatorHandler.push(ProductsScreen());
                },
              ),

              latestProductsState.when(
                data: (data) {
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
                  );
                },
                error: (error, stack) {
                  return Center(child: Text(error.toString()));
                },
                loading: () {
                  return CustomLoading();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
