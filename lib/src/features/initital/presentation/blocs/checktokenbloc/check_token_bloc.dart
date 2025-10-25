import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:Pitstop_Partner/src/features/initital/domain/usecases/check_token_params.dart';
import 'package:Pitstop_Partner/src/features/initital/domain/usecases/check_token_usecase.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:Pitstop_Partner/src/routes/app_router.dart';
import 'package:Pitstop_Partner/src/routes/app_routes.dart';

class CheckTokenBloc extends Cubit<void> {
  final CheckTokenUsecase _checkTokenUsecase;
  final router = getIt<AppRouter>().router;
  CheckTokenBloc(this._checkTokenUsecase) : super(null);

  Future checkTokenAndNavigate() async {
    final response = await _checkTokenUsecase.call(CheckTokenParams('tokenapp'));
    response.fold(
      (l) => router.goNamed(AppRoutes.onboarding.name),
      (r) {
        if (r == "") {
          router.goNamed(AppRoutes.onboarding.name);
        } else {
          router.goNamed(AppRoutes.welcomeMobile.name);
        }
      }
    );
  }
}
