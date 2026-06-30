import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/custom_loading.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/domain/location/entity/location_entity.dart';
import 'package:circle_mart_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/location/provider/location_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  DeliveryAddressScreenState createState() => DeliveryAddressScreenState();
}

class DeliveryAddressScreenState extends ConsumerState<MapScreen> {
  GoogleMapController? mapController;
  double? selectedLat;
  double? selectedLng;
  Marker? selectedMarker;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(locationProvider.notifier).getCurrentLocation();
    });
  }
  @override
  void dispose() {
    mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == "ar";
    final location = ref.watch(locationProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
        title: AppTranslate.paymentAndDelivery.tr(),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      body: location.when(
        data: (location) {
          if (location == null) {
            return CustomLoading();
          }
          return Stack(
            children: [
              GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(location.latitude, location.longitude),
                  zoom: 17,
                ),
                markers: {
                  if (selectedMarker != null) selectedMarker!,
                },
                onTap: (LatLng position) {
                  setState(() {
                    selectedLat = position.latitude;
                    selectedLng = position.longitude;

                    selectedMarker = Marker(
                      markerId: const MarkerId("selected_location"),
                      position: position,
                    );
                  });
                  ref.read(locationProvider.notifier).updateAddress(lat: location.latitude, lng: position.longitude);
                },
                myLocationEnabled: true,
                myLocationButtonEnabled: true,
                onMapCreated: (controller) {
                  mapController = controller;
                },

                onCameraMove: (position) {
                  selectedLat = position.target.latitude;
                  selectedLng = position.target.longitude;
                },
                onCameraIdle: () {
                  if (selectedLat != null && selectedLng != null) {
                    ref
                        .read(locationProvider.notifier)
                        .updateAddress(lat: selectedLat!, lng: selectedLng!);
                  }
                },
              ),
              Positioned(
                bottom: 30.h,
                  right: 13.w,
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(
                        context,
                        LocationEntity(
                          latitude: location.latitude,
                          longitude: location.longitude,
                          address: location.address,
                        ),
                      );
                    },
                    child: Container(
                      width: 101.w,
                      height: 39.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        color: AppColors.red
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.only(start: 8),
                        child: Row(
                          children: [
                            CustomSvgIcon(
                                assetName: AppIcons.mapWhite,
                              width: 18.w,height:25.h,
                            ),
                            SizedBox(width: 8.w,),
                            Text(AppTranslate.location.tr(),style: AppTextStyles().normalText().textColorNormal(AppColors.white),)
                          ],
                        ),
                      ),
                    ),
                  ),
              ),
            ],
          );
        },
        loading: () => CustomLoading(),
        error: (error, stack) => Center(child: Text(error.toString())),
      ),
    );
  }
}
