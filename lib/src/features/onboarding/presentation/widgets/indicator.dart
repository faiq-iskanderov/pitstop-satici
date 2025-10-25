import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';

class Indicator extends StatelessWidget {
  const Indicator({super.key, required this.expanded});
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(duration: Duration(milliseconds: 500),
          width: expanded == true ? 28.w : 9.w,
          height: 9.h,
          decoration: BoxDecoration(
    color: expanded == true ? AppColors.primary : AppColors.disabled,
    borderRadius: BorderRadius.all(Radius.circular(9))
          ),
          );
  }
}
