import 'package:circle_mart_app/injection.dart';
import 'package:circle_mart_app/multiproviders.dart';
import 'package:circle_mart_app/presentation/auth/login/screens/login_screen.dart';
import 'package:circle_mart_app/presentation/home_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'core/constants/constants.dart';

final navigatorKey = GlobalKey<NavigatorState>();
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await init();
  runApp(GenerateMultiProviders(
      child: EasyLocalization(
        supportedLocales: appLanguage.map((e) => Locale(e.languageCode,e.countryCode)).toList(),
        startLocale: Locale(appLanguage[0].languageCode,appLanguage[0].countryCode),
        saveLocale: false,
        useOnlyLangCode: false,
        useFallbackTranslations: true,
        fallbackLocale: Locale(appLanguage[0].languageCode,appLanguage[0].countryCode),
        path: 'assets/languages',
        child: const MyApp(),
      )));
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
      home: LogInScreen(),
    );
  }
}
