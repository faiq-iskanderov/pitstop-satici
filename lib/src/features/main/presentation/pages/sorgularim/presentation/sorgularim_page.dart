import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/sorgularim/presentation/widgets/sorgu_box.dart';

class SorgularimPage extends StatelessWidget {
  const SorgularimPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 10),
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
        color: AppColors.background
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100.0),
        child: Column(
          children: [
            SorguBox(),
            20.h.hg,
            SorguBox(),
            20.h.hg,
            SorguBox(),
            20.h.hg,
            SorguBox()
          ],
        ),
      ),
    );
  }
}