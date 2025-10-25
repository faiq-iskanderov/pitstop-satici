import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/shared/appbar_notifier.dart';
import 'package:Pitstop_Partner/src/core/shared/custom_back_button.dart';
import 'package:Pitstop_Partner/src/core/shared/custom_snackbar.dart';
import 'package:Pitstop_Partner/src/core/shared/main_appbar.dart';
import 'package:Pitstop_Partner/src/core/shared/search_field.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_dimens.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/widgets/sheet.dart';
import 'package:Pitstop_Partner/src/features/caryears/presentation/blocs/caryears_bloc.dart';
import 'package:Pitstop_Partner/src/features/caryears/presentation/blocs/caryears_state.dart';
import 'package:Pitstop_Partner/src/features/getting_started/presentation/notifiers/brand_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class CaryearScreen extends StatelessWidget {
  const CaryearScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(AppDimens.appbarHeight),
        child: MainAppbar(actions: null, leading: CustomBackButton()),
      ),
      body: BlocBuilder<CaryearsBloc, CaryearsState>(
        builder: (context, state) {
          if (state is CarYearsFailureState) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(CustomSnackbar(title: state.message));
            });
            return Sheet(data: null, isShimmer: true);
          } else if (state is CarYearsSuccessState) {
            return Column(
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
                  child: ColoredBox(
                    color: AppColors.background,
                    child: ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      itemCount: state.years.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Material(
                            borderRadius: BorderRadius.circular(15),
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(15),
                              onTap: () {
                                getIt<BrandNotifier>().setYear(
                                  state.years[index].toString(),
                                );
                    
                                context.pop();
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      width: 1,
                                      color: AppColors.disabled,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    10.w.wd,
                                    Text(
                                      state.years[index].toString(),
                                      style: GoogleFonts.dmSans(
                                        color: AppColors.secondary,
                                        letterSpacing: -0.5,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 18.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          } else {
            return Sheet(data: null, isShimmer: true);
          }
        },
      ),
    );
  }
}
