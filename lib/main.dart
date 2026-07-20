import 'package:bookia_store_app/injection.dart';
import 'package:bookia_store_app/presentation/splash_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/constants.dart';
import 'core/helpers/pref_helper.dart';
final navigatorKey = GlobalKey<NavigatorState>();
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await PrefHelper.init();
  await init();
  runApp(ProviderScope(
    child: EasyLocalization(
        supportedLocales: appLanguage.map((e) => Locale(e.languageCode,e.countryCode)).toList(),
        startLocale: Locale(appLanguage[0].languageCode,appLanguage[0].countryCode),
        saveLocale: true,
        useOnlyLangCode: false,
        useFallbackTranslations: true,
        fallbackLocale: Locale(appLanguage[0].languageCode,appLanguage[0].countryCode),
        path: 'assets/languages',
        child: const MyApp()),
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
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SplashScreen(),
    );
  }
}
