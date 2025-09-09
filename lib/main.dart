import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'app_pages.dart';
import 'base/build_config.dart';
import 'base/env_config.dart';
import 'helpers/app_language.dart';
import 'helpers/user_preferences.dart';
import 'manager/cart_manager.dart';
import 'network/graph_ql_service.dart';

void main() async {
  EnvConfig devConfig = EnvConfig(
    appName: "HandMmark Customemr",
    baseUrl: "",
    shouldCollectCrashLog: true,
  );

  BuildConfig.instantiate(
    envType: Environment.DEVELOPMENT,
    envConfig: devConfig,
  );

  WidgetsFlutterBinding.ensureInitialized();

  // Await the initialization of SharedPreferences
  await UserPreferences.init();
  await CartManager.init();

  // Initialize GraphQL service with GetX
  String token = UserPreferences.getToken() ?? "";

  if (token.isNotEmpty) {
    await Get.putAsync<GraphQLService>(
        () async => await GraphQLService().init(token: token));
  } else {
    await Get.putAsync<GraphQLService>(
        () async => await GraphQLService().init());
  }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final EnvConfig _envConfig = BuildConfig.instance.config;

  // @override
  // Widget build(BuildContext context) {
  //   return GetMaterialApp(
  //     debugShowCheckedModeBanner: false,
  //     title: 'Handmark Customer App',
  //     initialRoute: AppRoutes.writeReview, // splash,
  //     getPages: AppPages.pages,
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final currentRoute = Get.currentRoute;
    print("CurrentRoute:-------- $currentRoute");
    return FutureBuilder<Locale>(
      future: _getSavedLocale(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final Locale initialLocale = snapshot.data!;

        return ResponsiveSizer(
          builder: (context, orientation, deviceType) {
            return GetMaterialApp(
              title: _envConfig.appName,
              enableLog: true,
              locale: initialLocale,
              fallbackLocale: const Locale('en', 'US'),
              // supportedLocales: AppLocalizations.supportedLocales,
              // localizationsDelegates: AppLocalizations.localizationsDelegates,
              // initialBinding: InitialBinding(),
              debugShowCheckedModeBanner: false,
              getPages: AppPages.pages,
              initialRoute: AppPages.initial,
              theme: ThemeData(
                textSelectionTheme: TextSelectionThemeData(
                  cursorColor: AppColors.myColor,
                  selectionColor: Colors.blue.withOpacity(0.3),
                  selectionHandleColor: Colors.transparent,
                ),
                primarySwatch: AppColors.myColor,
                progressIndicatorTheme: const ProgressIndicatorThemeData(
                  color: AppColors.myColor,
                ),
                useMaterial3: false,
                visualDensity: VisualDensity.adaptivePlatformDensity,
                brightness: Brightness.light,
                primaryColor: AppColors.myColor,
                cardColor: AppColors.whiteColor,
                textTheme: TextTheme(
                  labelLarge: AppTextStyle.interFont(
                    AppValues.p18,
                    color: Colors.white,
                  ),
                ),
                appBarTheme: const AppBarTheme(
                  systemOverlayStyle: SystemUiOverlayStyle(
                    statusBarColor: Colors.transparent,
                    statusBarIconBrightness: Brightness.dark,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<Locale> _getSavedLocale() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedLanguageCode = prefs.getString('languageCode');
      print('Main.dart: Loaded saved language code: $savedLanguageCode');
      return savedLanguageCode != null
          ? Language.fromCode(savedLanguageCode).locale
          : Get.deviceLocale ?? const Locale('en', 'US');
    } catch (e) {
      print('Main.dart: Error loading saved locale: $e');
      return const Locale('en', 'US');
    }
  }
}
