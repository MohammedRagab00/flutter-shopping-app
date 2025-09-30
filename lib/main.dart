import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shopping_app/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale("en", "US"), Locale("ar", "EG")],
      path: 'assets/translations',
      fallbackLocale: Locale("en", "US"),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,

      debugShowCheckedModeBanner: false,
      title: 'Shopping App',
      theme: ThemeData(
        // colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        // appBarTheme: AppBarTheme(
        //   backgroundColor: ColorScheme.fromSeed(seedColor: Colors.cyan).primary,
        //   foregroundColor: Colors.white,
        // ),
      ),
      initialRoute: AppRoutes.welcome,
      routes: AppRoutes.getRoutes(),
    );
  }
}
