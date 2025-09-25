import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ue_app/core/routing/routes.dart';
import 'package:ue_app/feature/calf_registration/ui/calf_registration.dart';
import 'package:ue_app/feature/herf/boneless_meat_sale/ui/boneless_meat_sale.dart';
import 'package:ue_app/feature/herf/boneless_meat_sale/ui/next_boneless_sale.dart';
import 'package:ue_app/feature/herf/boneless_meat_sale/ui/scan_boneless_sale.dart';
import 'package:ue_app/feature/home/ui/home.dart';
import 'package:ue_app/feature/login/data/login_service/login_service.dart';
import 'package:ue_app/feature/login/data/repo/login_repo.dart';
import 'package:ue_app/feature/login/logic/cubit/login_cubit.dart';
import 'package:ue_app/feature/login/ui/login.dart';
import 'package:ue_app/feature/register/data/register_service/register_service.dart';
import 'package:ue_app/feature/register/data/repo/register_repo.dart';
import 'package:ue_app/feature/register/logic/cubit/register_cubit.dart';
import 'package:ue_app/feature/register/ui/register.dart';

class AppRouter {
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.login:
        final loginRepo = LoginRepo(loginService: LoginService());
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => LoginCubit(loginRepo: loginRepo),
            child: LoginScreen(),
          ),
        );

      case Routes.register:
        final registerRepo = RegisterRepo(registerService: RegisterService());
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => RegisterCubit(registerRepo: registerRepo),
            child: RegisterScreen(),
          ),
        );

      case Routes.home:
        return MaterialPageRoute(builder: (_) => Home());

      case Routes.calfRegistration:
        return MaterialPageRoute(builder: (_) => CalfRegistration());

      case Routes.bonelessMeatSale:
        return MaterialPageRoute(builder: (_) => BonelessMeatSale());

      case Routes.nextBonelessSale:
        return MaterialPageRoute(builder: (_) => NextBonelessSale());

      case Routes.scanBonelessSale:
        return MaterialPageRoute(builder: (_) => ScanBonelessSale());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text(
                'No route defined for ${settings.name}',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
        );
    }
  }
}
