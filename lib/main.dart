import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ue_app/core/helper/cash_helper.dart';
import 'package:ue_app/core/routing/app_router.dart';
import 'package:ue_app/core/routing/routes.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:device_preview/device_preview.dart';
import 'package:ue_app/core/theme/colors_manger.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CachHelper.init();
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isLoggedIn = CachHelper.getData(key: 'isLoggedIn') ?? false;
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          builder: DevicePreview.appBuilder,
          initialRoute: isLoggedIn ? Routes.home : Routes.login,
          onGenerateRoute: AppRouter.generateRoute,
          supportedLocales: const [
            Locale('ar'),
          ],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: ThemeData(
            appBarTheme: const AppBarTheme(
              backgroundColor: ColorsManager.appbarColor,
              iconTheme: IconThemeData(color: Colors.white),
            ),
            scaffoldBackgroundColor:ColorsManager.white 
          ),
        );
      },
    );
  }
}
