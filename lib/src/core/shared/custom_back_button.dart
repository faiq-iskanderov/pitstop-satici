import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:Pitstop_Partner/src/core/shared/appbar_notifier.dart';
import 'package:Pitstop_Partner/src/core/utils/app_icons.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key, this.focusNode});
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
          if (focusNode != null) {
            focusNode!.unfocus();
          }

          getIt<AppbarNotifier>().setOpened(false);

          context.pop();
          
        },
        child: Image.asset(AppIcons.arrowBack),
      );
  }
}