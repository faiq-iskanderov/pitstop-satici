import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/more/presentation/notifiers/switch_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class PreferenceButton extends StatelessWidget {
  const PreferenceButton({
    super.key,
    required this.icon,
    required this.ontap,
    required this.text,
    this.isCheck,
    this.color
  });
  final VoidCallback? ontap;
  final Widget icon;
  final String text;
  final bool? isCheck;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: InkWell(
        onTap: ontap ?? () {
          getIt<SwitchNotifier>().change(!getIt<SwitchNotifier>().value);
        },
        child: ListTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
            side: BorderSide(width: 1, color: color ?? AppColors.borderColor)
          
          ),
          leading: icon,
          title: Text(
            text,
            style: GoogleFonts.montserrat(
              color: color ?? AppColors.secondary,
              fontWeight: FontWeight.w500,
              fontSize: 18.sp,
            ),
          ),
          trailing: isCheck == true ? ValueListenableBuilder(valueListenable: getIt<SwitchNotifier>(), builder: (context, value, child) {
            return CupertinoSwitch(value: value, onChanged: (newValue) {
            getIt<SwitchNotifier>().change(newValue);
          });
          }) : null,
        ),
      ),
    );
  }
}
