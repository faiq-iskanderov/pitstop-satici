import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/shared/newappbar.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/home/presentation/notifiers/welcome_notifier.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/home/presentation/widgets/home_page_search.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/home/presentation/widgets/welcome_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100.h),
        child: Newappbar(padding: 10.0, blank: false),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: ListView(
          children: [
            // welcome notifier icindeki show = true olduqda xosh gorduk elementi gorunur eks halda bosluq
            Consumer<WelcomeNotifier>(
              builder: (context, state, child) {
                if (state.show == true) {
                  return WelcomeWidget();
                } else {
                  return const SizedBox();
                }
              },
            ),
            20.h.hg, HomePageSearch(),
          ],
        ),
      ),
    );
  }
}
