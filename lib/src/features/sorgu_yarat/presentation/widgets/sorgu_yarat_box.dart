import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:Pitstop_Partner/src/core/shared/custom_snackbar.dart';
import 'package:Pitstop_Partner/src/core/shared/edit_button.dart';
import 'package:Pitstop_Partner/src/core/shared_functions/shared_functions.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_images.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/sorgu_yarat/presentation/widgets/gallery_sheet.dart';

class SorguYaratBox extends StatelessWidget {
  SorguYaratBox({super.key});
  List<AssetEntity>? images = [];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        margin: const EdgeInsets.only(top: 31.0),
        color: AppColors.background,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            width: double.infinity,
            height: 132.h,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Image.asset(AppImages.engine),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: EditButton(
                    label: AppTexts.sekilYukle,
                    onpressed: () async {
                      final PermissionStatus? status;

                      status = await Permission.photos.request();
                      debugPrint("Permission status: $status");

                      if (status.isDenied || status.isPermanentlyDenied) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            CustomSnackbar(title: AppTexts.sekilIcaze),
                          );
                        });
                      } else {
                        WidgetsBinding.instance.addPostFrameCallback((_) async {
                          images = await SharedFunctions.loadImages();
                        });
                      }
                    },
                    color: AppColors.background,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  

  _showSheet(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return GallerySheet(images: images);
      },
    );
  }
}
