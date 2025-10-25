import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:Pitstop_Partner/src/core/shared/appbar_notifier.dart';
import 'package:Pitstop_Partner/src/core/shared/cubegrid_indicator.dart';
import 'package:Pitstop_Partner/src/core/shared/custom_back_button.dart';
import 'package:Pitstop_Partner/src/core/shared/main_appbar.dart';
import 'package:Pitstop_Partner/src/core/shared/search_field.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/features/brand/presentation/bloc/brand_bloc.dart';
import 'package:Pitstop_Partner/src/features/brand/presentation/bloc/brand_state.dart';
import 'package:Pitstop_Partner/src/features/brand/presentation/widgets/brand_list_item.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:Pitstop_Partner/src/routes/app_routes.dart';
import 'package:provider/provider.dart';

class BrandScreen extends StatelessWidget {
  const BrandScreen({super.key, this.focusNode});
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if(focusNode != null) {
          focusNode!.unfocus();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.secondary,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(60.h),
          child: MainAppbar(actions: null, leading: CustomBackButton(focusNode: focusNode)),
        ),
        body: Stack(
          children: [
            BlocBuilder<BrandBloc, BrandState>(
              builder: (context, state) {
                if (state is BrandInitial) {
                  return const CubegridIndicator(color: AppColors.primary);
                } else if (state is BrandLoading) {
                  return const CubegridIndicator(color: AppColors.primary);
                } else if (state is BrandFailure) {
                  context.go(AppRoutes.noInternet.path);
                } else if (state is BrandSuccess) {
                  
                  return SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child: Column(
                      children: [
                        SearchField(
                                controller:
                                    getIt<AppbarNotifier>().currentPage == "brand"
                                    ? getIt<AppbarNotifier>().controller
                                    : getIt<AppbarNotifier>().currentPage == "model"
                                    ? getIt<AppbarNotifier>().modelsController
                                    : getIt<AppbarNotifier>().yearcontroller,
                                focusNode:
                                    getIt<AppbarNotifier>().currentPage == "brand"
                                    ? getIt<AppbarNotifier>().focusNode
                                    : getIt<AppbarNotifier>().currentPage == "model"
                                    ? getIt<AppbarNotifier>().modelsFocusNode
                                    : getIt<AppbarNotifier>().yearFocusNode,
                                appbarNotifier: getIt<AppbarNotifier>(),
                              ),
                        Expanded(
                          child: Consumer<AppbarNotifier>(
                            builder: (context, stateappbarnotifier, child) {
                              return ColoredBox(
                                color: AppColors.background,
                                child: ListView.builder(
                                  physics: const BouncingScrollPhysics(),
                                  itemCount: stateappbarnotifier.filteredData.length,
                                  itemBuilder: (context, index) {
                                    return BrandListItem(
                                      brands: stateappbarnotifier.filteredData,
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
                return const SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}
