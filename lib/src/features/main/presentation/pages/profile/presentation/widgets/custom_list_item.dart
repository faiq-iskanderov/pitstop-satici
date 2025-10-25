
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/blocs/carmodels_bloc.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/blocs/carmodels_event.dart';
import 'package:Pitstop_Partner/src/features/caryears/presentation/blocs/caryears_bloc.dart';
import 'package:Pitstop_Partner/src/features/caryears/presentation/blocs/caryears_event.dart';
import 'package:Pitstop_Partner/src/features/getting_started/presentation/notifiers/brand_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:provider/provider.dart';

class CustomListItem extends StatelessWidget {
  const CustomListItem({super.key, required this.items, required this.index, required this.flag});
  final List<dynamic> items;
  final int index;
  final String flag;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          if (flag == 'brand') {
            _pressBrand(context);
          } else if (flag == 'model' ) {
            _pressModel(context);
          } else {
            _pressYear(context);
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(width: 1, color: AppColors.disabled)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              10.w.wd,
              Text(
                flag == 'il' ? items[index].toString() : items[index].name!,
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
    );
  }

  void _pressBrand(BuildContext context) {
    getIt<BrandNotifier>()..setBrand(items[index].name, "")..clearModel()..clearYear();
    context.read<CarmodelsBloc>().add(LoadCarModelsEvent(items[index].name));
    context.pop();
  }

  void _pressModel(BuildContext context) {
    getIt<BrandNotifier>().setmodel(items[index].name);
    context.read<CaryearsBloc>().add(LoadCarYearsEvent(brandName: getIt<BrandNotifier>().brand, modelName: getIt<BrandNotifier>().model));
    context.pop();
  }

  void _pressYear(BuildContext context) {
    getIt<BrandNotifier>().setYear(items[index].toString());
    context.pop();
  }
}