import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/home/presentation/notifiers/welcome_notifier.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/profile/presentation/notifiers/profile_image_notifier.dart';
import 'package:Pitstop_Partner/src/features/register/presentation/notifiers/field_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:Pitstop_Partner/src/core/shared/appbar_notifier.dart';
import 'package:Pitstop_Partner/src/features/brand/presentation/bloc/brand_bloc.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/blocs/carmodels_bloc.dart';
import 'package:Pitstop_Partner/src/features/caryears/presentation/blocs/caryears_bloc.dart';
import 'package:Pitstop_Partner/src/features/getting_started/presentation/notifiers/brand_notifier.dart';
import 'package:Pitstop_Partner/src/features/initital/presentation/blocs/apiloginbloc/api_login_bloc.dart';
import 'package:Pitstop_Partner/src/features/initital/presentation/blocs/checktokenbloc/check_token_bloc.dart';
import 'package:Pitstop_Partner/src/features/otp/presentation/notifiers/base_notifier.dart';
import 'package:Pitstop_Partner/src/features/otp/presentation/notifiers/completed_notifier.dart';
import 'package:Pitstop_Partner/src/features/sorgu_yarat/presentation/notifier/image_notifier.dart';
import 'package:Pitstop_Partner/src/features/welcome_mobile.dart/presentation/notifiers/button_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:Pitstop_Partner/src/routes/app_router.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configurationDI();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = getIt<AppRouter>().router;
    return ScreenUtilInit(
      designSize: Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => getIt<ButtonNotifier>()),
            ChangeNotifierProvider(create: (_) => getIt<CompletedNotifier>()),
            ChangeNotifierProvider(create: (_) => getIt<BaseNotifier>()),
            ChangeNotifierProvider(create: (_) => getIt<BrandNotifier>()),
            BlocProvider(create: (_) => getIt<ApiLoginBloc>()),
            BlocProvider(create: (_) => getIt<CheckTokenBloc>()),
            BlocProvider(create: (_) => getIt<BrandBloc>()),
            BlocProvider(create: (_) => getIt<CarmodelsBloc>()),
            BlocProvider(create: (_) => getIt<CaryearsBloc>()),
            ChangeNotifierProvider(create: (_) => getIt<AppbarNotifier>()),
            ChangeNotifierProvider(create: (_) => getIt<ImageNotifier>()),
            ChangeNotifierProvider(create: (_) => getIt<FieldNotifier>()),
            ChangeNotifierProvider(create: (_) => getIt<ProfileImageNotifier>()),
            ChangeNotifierProvider(create: (_) => getIt<WelcomeNotifier>())
            
          ],
          child: MaterialApp.router(
            theme: ThemeData(
              textSelectionTheme: TextSelectionThemeData(cursorColor: AppColors.primary)
            ),
            routerConfig: router,
            debugShowCheckedModeBanner: false,
            
          )
        );
      },
    );
  }
}
