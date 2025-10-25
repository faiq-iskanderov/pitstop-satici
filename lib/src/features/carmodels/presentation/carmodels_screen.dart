import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:Pitstop_Partner/src/core/shared/appbar_notifier.dart';
import 'package:Pitstop_Partner/src/core/shared/custom_back_button.dart';
import 'package:Pitstop_Partner/src/core/shared/custom_snackbar.dart';
import 'package:Pitstop_Partner/src/core/shared/main_appbar.dart';
import 'package:Pitstop_Partner/src/core/shared/search_field.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_dimens.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/blocs/carmodels_bloc.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/blocs/carmodels_state.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/widgets/carmodels_list_item.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/widgets/sheet.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:provider/provider.dart';

class CarmodelsScreen extends StatelessWidget {
  const CarmodelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(AppDimens.appbarHeight),
        child: MainAppbar(actions: null, leading: CustomBackButton()),
      ),
      body: BlocBuilder<CarmodelsBloc, CarModelsState>(
        builder: (context, state) {
          if (state is CarModelsLoadingState) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              getIt<AppbarNotifier>().setModels([]);
            });
            return Sheet(data: null, isShimmer: true);
          } else if (state is CarModelsFailureState) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(CustomSnackbar(title: state.message!));
            });
            return Sheet(data: null, isShimmer: true);
          } else if (state is CarModelsSuccessState) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              getIt<AppbarNotifier>().setModels(state.carModelsEntity.data!);
            });
            return SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Column(
                children: [
                  SearchField(
                    controller: getIt<AppbarNotifier>().currentPage == "brand"
                        ? getIt<AppbarNotifier>().controller
                        : getIt<AppbarNotifier>().currentPage == "model"
                        ? getIt<AppbarNotifier>().modelsController
                        : getIt<AppbarNotifier>().yearcontroller,
                    focusNode: getIt<AppbarNotifier>().currentPage == "brand"
                        ? getIt<AppbarNotifier>().focusNode
                        : getIt<AppbarNotifier>().currentPage == "model"
                        ? getIt<AppbarNotifier>().modelsFocusNode
                        : getIt<AppbarNotifier>().yearFocusNode,
                    appbarNotifier: getIt<AppbarNotifier>(),
                  ),
                  Flexible(
                    child: Consumer<AppbarNotifier>(
                      builder: (context, stateappbarnotifier, child) {
                        return ColoredBox(
                          color: AppColors.background,
                          child: ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            itemCount:
                                stateappbarnotifier.filteredModelData.length,
                            itemBuilder: (context, index) {
                              return CarmodelsListItem(
                                brands: stateappbarnotifier.filteredModelData,
                                index: index,
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }
          return Sheet(data: null, isShimmer: true);
        },
      ),
    );
  }
}
