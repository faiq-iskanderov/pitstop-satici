import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/shared/custom_snackbar.dart';
import 'package:Pitstop_Partner/src/core/shared/row_button.dart';
import 'package:Pitstop_Partner/src/core/shared_functions/shared_functions.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';

class ProfileInfo extends StatelessWidget {
  const ProfileInfo({super.key, this.photoUrl});
  final String? photoUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 100.w,
          height: 100.h,
          child: Stack(
            children: [
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: InkWell(
                    onTap: () {
                      _showProfileSheet(context);
                    },
                    child: CircleAvatar(
                      backgroundImage: NetworkImage(
                        photoUrl ??
                            "https://upload.wikimedia.org/wikipedia/en/thumb/d/d6/Superman_Man_of_Steel.jpg/250px-Superman_Man_of_Steel.jpg",
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: IconButton(
                  style: IconButton.styleFrom(
                     backgroundColor: AppColors.background,
                     padding: const EdgeInsets.all(6),
                     minimumSize: Size(30.w, 30.h)
                  ),
                  onPressed: () {
                    _showProfileSheet(context);
                  },
                  icon: Icon(CupertinoIcons.photo_camera_solid),
                ),
              ),
            ],
          ),
        ),
        9.h.hg,
        Text(
          "Super Mexman",
          style: GoogleFonts.dmSans(
            color: AppColors.secondary,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.4,
          ),
        ),
        Text(
          "+99455 556 76 64",
          style: GoogleFonts.dmSans(
            color: AppColors.exPrimary,
            fontSize: 14.sp,
            fontWeight: FontWeight.normal,
            letterSpacing: -0.3,
          ),
        ),
        16.h.hg,
      ],
    );
  }

  _showProfileSheet(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.only(
            left: 40.0,
            right: 10.0,
            bottom: 35.0,
            top: 10.0,
          ),
          child: Wrap(
            children: [
              RowButton(
                onPressed: () async {
                  final String result =
                      await SharedFunctions.requestPermission();
                  if (result == 'allowed') {
                    final images = await SharedFunctions.loadImages();
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      SharedFunctions.showSheet(context, images!);
                    });
                  } else if (result == 'denied') {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      context.pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        CustomSnackbar(title: AppTexts.cameraIcaze),
                      );
                    });
                  } else {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      context.pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        CustomSnackbar(
                          title: AppTexts.goToSettings,
                          duration: const Duration(seconds: 3),
                          actionLabel: AppTexts.parametrler,
                          onAction: openAppSettings,
                        ),
                      );
                    });
                  }
                },
                text: AppTexts.sekilElaveEt,
                icon: Icon(CupertinoIcons.add, color: AppColors.primary),
              ),
              RowButton(
                onPressed: () {
                  context.pop();
                },
                text: AppTexts.sekilSil,
                icon: Icon(
                  CupertinoIcons.trash_fill,
                  color: AppColors.errorColor,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
