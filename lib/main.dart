import 'package:circle_mart_app/core/helpers/pref_helper.dart';
import 'package:circle_mart_app/domain/cart/entity/cart_product_entity.dart';
import 'package:circle_mart_app/firebase_options.dart';
import 'package:circle_mart_app/injection.dart';
import 'package:circle_mart_app/presentation/home/screens/home_screen.dart';
import 'package:circle_mart_app/presentation/splash_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';
import 'core/constants/constants.dart';
import 'core/notification_service/notification_service.dart';
import 'data/cart/model/cart_model.dart';

final navigatorKey = GlobalKey<NavigatorState>();
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Hive.initFlutter();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await NotificationService().init();
  Hive.registerAdapter(CartProductEntityAdapter());
  Hive.registerAdapter(CartModelAdapter());

  await Hive.openBox<CartModel>('cartBox');
  await init();
  await PrefHelper.init();
  runApp(ProviderScope(
    child: EasyLocalization(
      supportedLocales: appLanguage.map((e) => Locale(e.languageCode,e.countryCode)).toList(),
      startLocale: Locale(appLanguage[0].languageCode,appLanguage[0].countryCode),
      saveLocale: true,
      useOnlyLangCode: false,
      useFallbackTranslations: true,
      fallbackLocale: Locale(appLanguage[0].languageCode,appLanguage[0].countryCode),
      path: 'assets/languages',
      child: const MyApp(),
    ),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeScreen(),
    );
  }
}
