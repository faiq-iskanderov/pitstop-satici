import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:Pitstop_Partner/src/core/shared/appbar_notifier.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_images.dart';
import 'package:Pitstop_Partner/src/features/brand/presentation/bloc/brand_bloc.dart';
import 'package:Pitstop_Partner/src/features/brand/presentation/bloc/brand_event.dart';
import 'package:Pitstop_Partner/src/features/brand/presentation/bloc/brand_state.dart';
import 'package:Pitstop_Partner/src/features/initital/presentation/blocs/checktokenbloc/check_token_bloc.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:Pitstop_Partner/src/routes/app_routes.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<BrandBloc>().add(LoadBrandsEvent());
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: BlocBuilder<BrandBloc, BrandState>(
        builder: (context, state) {
          if (state is BrandLoading) {
            return Center(child: Image.asset(AppImages.logo));
          } else if (state is BrandSuccess) {
            getIt<CheckTokenBloc>().checkTokenAndNavigate();
            getIt<AppbarNotifier>().setBrands(state.brands!);
            return Center(child: Image.asset(AppImages.logo));
          } else if (state is BrandFailure) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.go("${AppRoutes.noInternet.path}/${AppRoutes.splash.name}/nointernet");
            });
            debugPrint(state.message);
          }
          return Center(child: Image.asset(AppImages.logo));
        },
      ),
    );
  }
}
