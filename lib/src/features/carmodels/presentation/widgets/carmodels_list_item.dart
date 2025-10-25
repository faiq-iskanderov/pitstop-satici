import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/entities/car_models_entity.dart';
import 'package:Pitstop_Partner/src/features/caryears/presentation/blocs/caryears_bloc.dart';
import 'package:Pitstop_Partner/src/features/caryears/presentation/blocs/caryears_event.dart';
import 'package:Pitstop_Partner/src/features/getting_started/presentation/notifiers/brand_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class CarmodelsListItem extends StatelessWidget {
  const CarmodelsListItem({
    super.key,
    required this.brands,
    required this.index,
  });
  final List<DatumEntity> brands;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric( vertical: 5),
      child: Material(
        borderRadius: BorderRadius.circular(15),
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () {
            getIt<BrandNotifier>()..setmodel(brands[index].name!)..setYear(AppTexts.il);
            context.read<CaryearsBloc>().add(LoadCarYearsEvent(brandName: getIt<BrandNotifier>().brand, modelName: getIt<BrandNotifier>().model));
            context.pop();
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
                  brands[index].name!,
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
  }
}
