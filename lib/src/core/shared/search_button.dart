import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:Pitstop_Partner/src/core/shared/appbar_notifier.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class SearchButton extends StatelessWidget {
  const SearchButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      key: ValueKey('icon'),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      child: InkWell(
        overlayColor: WidgetStatePropertyAll(Colors.transparent),
        onTap: () {
          if (getIt<AppbarNotifier>().currentPage == "brand") {
            getIt<AppbarNotifier>()
              ..draggableController.animateTo(
                1,
                duration: const Duration(milliseconds: 100),
                curve: Curves.easeInOut,
              )
              ..setOpened(true)
              ..focusNode.requestFocus();
          } else {
            getIt<AppbarNotifier>()
              ..modeldraggableController.animateTo(
                1,
                duration: const Duration(milliseconds: 100),
                curve: Curves.easeInOut,
              )
              ..setOpened(true)
              ..modelsFocusNode.requestFocus();
          }
        },
        child: Icon(CupertinoIcons.search, color: AppColors.background),
      ),
    );
  }
}