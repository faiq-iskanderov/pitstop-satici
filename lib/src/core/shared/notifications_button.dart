import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:Pitstop_Partner/src/core/utils/app_icons.dart';
import 'package:Pitstop_Partner/src/routes/app_routes.dart';

class NotificationsButton extends StatelessWidget {
  const NotificationsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      key: ValueKey('icon'),
      padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 16.0),
      child: InkWell(
        overlayColor: WidgetStatePropertyAll(Colors.transparent),
        onTap: () {
          context.push(AppRoutes.notifications.path);
        },
        child: Stack(
          children: [
            Image.asset(AppIcons.bell, width: 22.w,),
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(100)),
                  color: Colors.redAccent
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
