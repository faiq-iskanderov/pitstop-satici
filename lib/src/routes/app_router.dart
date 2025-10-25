import 'package:Pitstop_Partner/src/features/magaza_register/presentation/magaza_register_screen.dart';
import 'package:Pitstop_Partner/src/features/satici_register/presentation/satici_register_screen.dart';
import 'package:Pitstop_Partner/src/features/seller_type/presentation/seller_type_screen.dart';
import 'package:Pitstop_Partner/src/features/welcome_mobile.dart/presentation/login_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/carmodels_screen.dart';
import 'package:Pitstop_Partner/src/features/caryears/presentation/caryear_screen.dart';
import 'package:Pitstop_Partner/src/features/faq/presentation/faq_screen.dart';
import 'package:Pitstop_Partner/src/features/getting_started/presentation/getting_started_page.dart';
import 'package:Pitstop_Partner/src/features/brand/presentation/brand_screen.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/main_wrapper.dart';
import 'package:Pitstop_Partner/src/features/no_internet/presentation/no_internet_page.dart';
import 'package:Pitstop_Partner/src/features/notifications/presentation/notifications_page.dart';
import 'package:Pitstop_Partner/src/features/onboarding/presentation/onboarding_page.dart';
import 'package:Pitstop_Partner/src/features/otp/presentation/otp_page.dart';
import 'package:Pitstop_Partner/src/features/register/presentation/register_page.dart';
import 'package:Pitstop_Partner/src/features/sorgu_yarat/presentation/sorgu_yarat_page.dart';
import 'package:Pitstop_Partner/src/features/splash/presentation/splash_page.dart';
import 'package:Pitstop_Partner/src/routes/app_routes.dart';

class AppRouter {
  GoRouter get router => _router;

  final GlobalKey<NavigatorState> navGlobalKey = GlobalKey<NavigatorState>(
    debugLabel: 'root',
  );

  late final GoRouter _router = GoRouter(
    initialLocation: AppRoutes.splash.path,
    navigatorKey: navGlobalKey,
    debugLogDiagnostics: true,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.onboarding.path,
        name: AppRoutes.onboarding.name,
        builder: (context, state) => OnboardingPage(),
      ),
      GoRoute(
        path: AppRoutes.welcomeMobile.path,
        name: AppRoutes.welcomeMobile.name,
        builder: (context, state){
          final String? number = state.uri.queryParameters['number'];
          return LoginPage(number: number);
        },
      ),
      GoRoute(
        path: AppRoutes.otp.path,
        name: AppRoutes.otp.name,

        builder: (context, state) {
          final number = state.uri.queryParameters['number'];
          return OtpPage(number: number);
        },
      ),
      GoRoute(
        path: AppRoutes.register.path,
        name: AppRoutes.register.name,
        builder: (context, state) {
          final String? number = state.uri.queryParameters['number'];
          return RegisterPage(number: number,);
        },
      ),
      GoRoute(
        path: AppRoutes.gettingStarted.path,
        name: AppRoutes.gettingStarted.name,
        builder: (context, state) => GettingStartedPage(),
      ),
      GoRoute(path: AppRoutes.mainWrapper.path, name: AppRoutes.mainWrapper.name, builder: (context, state) => MainWrapper()),
      GoRoute(path: AppRoutes.brand.path, name: AppRoutes.brand.name, builder: (context, state) => BrandScreen()),
      GoRoute(path: AppRoutes.model.path, name: AppRoutes.model.name, builder: (context, state) => CarmodelsScreen()),
      GoRoute(path: AppRoutes.year.path, name: AppRoutes.year.name, builder: (context, state) => CaryearScreen()),
      GoRoute(path: "${AppRoutes.noInternet.path}/:path/:message", name: AppRoutes.noInternet.name, builder: (context, state) {
        final String path = state.pathParameters['path']!;
        final String message = state.pathParameters['message']!;
        return NoInternetPage(path: path, message: message,);
      }),
      GoRoute(path: AppRoutes.splash.path, name: AppRoutes.splash.name, builder: (context, state) => SplashPage(),),
      GoRoute(path: AppRoutes.faq.path, name: AppRoutes.faq.name, builder: (context, state) => FaqScreen(),),
      GoRoute(path: AppRoutes.notifications.path, name: AppRoutes.notifications.name, builder: (context , state) => NotificationsPage()),
      GoRoute(path: AppRoutes.sorguyarat.path, name: AppRoutes.sorguyarat.name, builder: (context, state) => SorguYaratPage()),
      GoRoute(path: AppRoutes.sellerType.path, name: AppRoutes.sellerType.name, builder: (context, state) => SellerTypeScreen()),
      GoRoute(path: "${AppRoutes.saticiRegister.path}/:name", name: AppRoutes.saticiRegister.name, builder: (context, state) {
        final String name = state.pathParameters['name']!;
        return SaticiRegisterScreen(name: name);
      }),
      GoRoute(path: AppRoutes.magazaRegister.path, name: AppRoutes.magazaRegister.name, builder: (context, state) => MagazaRegisterScreen())
    ],
  );
}
