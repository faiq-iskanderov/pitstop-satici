import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:Pitstop_Partner/src/core/shared/custom_snackbar.dart';
import 'package:Pitstop_Partner/src/core/shared_functions/shared_functions.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';

class ImageSheet extends StatelessWidget {
  const ImageSheet({super.key, required this.images});
  final List<AssetEntity> images;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 30.0, left: 5.0, right: 5.0),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.5,
        minChildSize: 0.5,
        maxChildSize: 0.7,
        builder: (context, scrollController) {
          return GridView.builder(
            shrinkWrap: true,
            itemCount: images.length + 1,
            controller: scrollController,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 5,
              crossAxisSpacing: 5,
              crossAxisCount: 3,
            ),
            itemBuilder: (context, index) {
              if (index == 0) {
                return GestureDetector(
                  onTap: () async {
                    final String result = await SharedFunctions.requestCameraPermission();
                    if (result == 'denied') {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                      context.pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        CustomSnackbar(title: AppTexts.sekilIcaze),
                      );
                    });
                    } else if (result == 'allowed') {
                      await SharedFunctions.openCamera();
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        context.pop();
                        context.pop();

                      });
                    } else {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                      context.pop();
                      context.pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        CustomSnackbar(
                          title: AppTexts.goToSettingsCamera,
                          duration: const Duration(seconds: 3),
                          actionLabel: AppTexts.parametrler,
                          onAction: openAppSettings,
                        ),
                      );
                    });
                    }
                  },
                  child: ColoredBox(
                    color: AppColors.secondary,
                    child: Icon(
                      CupertinoIcons.camera_fill,
                      color: AppColors.background,
                    ),
                  ),
                );
              }
              return FutureBuilder<Uint8List?>(
                future: images[index - 1].thumbnailData,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return ColoredBox(
                      color: AppColors.disabled,
                      child: SizedBox(width: 200.w, height: 200.h),
                    );
                  } else if (snapshot.hasError || snapshot.data == null) {
                    return SizedBox(
                      width: 200.w,
                      height: 200.w,
                      child: Icon(Icons.broken_image),
                    );
                  } else {
                    return InkWell(
                      onTap: () {},
                      child: Image.memory(snapshot.data!, fit: BoxFit.cover),
                    );
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}
