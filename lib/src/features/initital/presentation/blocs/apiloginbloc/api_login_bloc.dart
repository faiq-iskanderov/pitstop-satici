import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:Pitstop_Partner/src/core/constants/api_constants.dart';
import 'package:Pitstop_Partner/src/features/initital/domain/usecases/api_login_usecase.dart';
import 'package:Pitstop_Partner/src/features/initital/presentation/blocs/apiloginbloc/api_login_event.dart';
import 'package:Pitstop_Partner/src/features/initital/presentation/blocs/apiloginbloc/api_login_state.dart';

class ApiLoginBloc extends Bloc<ApiLoginEvent, ApiLoginState>{
  final ApiLoginUsecase _apiLoginUsecase;

  ApiLoginBloc(this._apiLoginUsecase): super(ApiLoginInitial()) {
    on<ApiSignInEvent>(_login);

    add(ApiSignInEvent(apiToken: ApiConstants.apiToken, apiSecret: ApiConstants.apiSecret));
  }

  Future _login(ApiSignInEvent event, Emitter emitter) async {
    emitter(ApiLoginLoadingState());
    final response = await _apiLoginUsecase.call(Params(event.apiToken, event.apiSecret));
    response.fold(
      (l) => emitter(ApiLoginFailureState(l.toString())),
      (r) => emitter(ApiLoginSuccessState(r))
    );
  }
}