import 'dart:io';

import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/shared/primary_button.dart';
import 'package:Pitstop_Partner/src/core/shared/secondary_button.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_icons.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/home/presentation/notifiers/welcome_notifier.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/profile/presentation/notifiers/profile_image_notifier.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/profile/presentation/widgets/blank_profile_banner.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});
  final ValueNotifier<bool> edit = ValueNotifier<bool>(false);
  final TextEditingController magazaadicontroller = TextEditingController();
  final TextEditingController fullnamecontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            // banner profileimagenotifierin icindeki magza adina gore deyisir
            ValueListenableBuilder(
              valueListenable: edit,
              builder: (context, value, child) {
                if (value == false) {
                  return Consumer<ProfileImageNotifier>(
                    builder: (context, state, child) {
                      if (state.storeName != AppTexts.magazateyin) {
                        return const SizedBox();
                      } else {
                        return const BlankProfileBanner();
                      }
                    },
                  );
                } else {
                  return const SizedBox();
                }
              },
            ),
            28.h.hg,
            // profile photo
            Align(
              alignment: Alignment.center,
              child: Stack(
                children: [
                  Consumer<ProfileImageNotifier>(
                    builder: (context, state, child) {
                      if (state.profilePhoto == null) {
                        return CircleAvatar(
                          radius: 60,
                          child: Image.asset(AppIcons.blankProfile),
                        );
                      } else {
                        return CircleAvatar(
                          radius: 60,
                          backgroundImage: FileImage(state.profilePhoto!),
                        );
                      }
                    },
                  ),
                  ValueListenableBuilder(
                    valueListenable: edit,
                    builder: (context, value, child) {
                      if (value == true) {
                        return InkWell(
                          borderRadius: BorderRadius.circular(60.0),
                          onTap: () {
                            _cameraorphotosdialog(context);
                          },
                          child: CircleAvatar(
                            radius: 60,
                            backgroundColor: Colors.white.withValues(
                              alpha: 0.3,
                            ),
                            child: Icon(
                              CupertinoIcons.camera_fill,
                              color: AppColors.background,
                            ),
                          ),
                        );
                      } else {
                        return const SizedBox();
                      }
                    },
                  ),
                ],
              ),
            ),
            30.h.hg,
            // info
            Consumer<ProfileImageNotifier>(
              builder: (context, state, child) {
                return ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _buildInfoRow(
                      icon: Icon(Icons.webhook, color: AppColors.primary),
                      title: state.storeName,
                      controller: magazaadicontroller,
                    ),
                    12.h.hg,
                    _buildInfoRow(
                      icon: Icon(
                        Icons.person_2_outlined,
                        color: AppColors.primary,
                      ),
                      title: state.fullName,
                      controller: fullnamecontroller,
                    ),
                    12.h.hg,
                    _buildInfoRow(
                      icon: Icon(Icons.phone, color: AppColors.primary),
                      title: "+99451 623 25 87",
                      active: false,
                    ),
                  ],
                );
              },
            ),
            30.h.hg,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                AppTexts.satisetdiyiniz,
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                  color: AppColors.secondary,
                ),
              ),
            ),
            // satis etdiyim markalar grid view >>>
            15.h.hg,
            ValueListenableBuilder(
              valueListenable: edit,
              builder: (context, value, child) {
                return Consumer<ProfileImageNotifier>(
                  builder: (context, state, child) {
                    if (state.markalar.isEmpty) {
                      return SizedBox(
                        width: 70.w,
                        height: 40.h,
                        child: ConstrainedBox(
                          constraints: BoxConstraints.tightFor(width: 70.w, height: 40.h),
                          child: ElevatedButton.icon(
                            
                            style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(0)),
                            onPressed: () {
                              edit.value = !value;
                            },
                            
                            label: Text(
                              AppTexts.elaveet,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                fontSize: 18.sp,
                                color: AppColors.secondary
                              ),
                              
                            ),
                            icon: Icon(CupertinoIcons.add, color: AppColors.secondary,),
                          ),
                        ),
                      );
                    } else {
                      return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: TextField(
                          enabled: value,
                          decoration: InputDecoration(
                            hint: Text(
                              state.markalartitle,
                              style: GoogleFonts.montserrat(
                                color: AppColors.disabled,
                                fontWeight: FontWeight.w500,
                                fontSize: 18.sp,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: value == false
                                    ? AppColors.borderColor
                                    : AppColors.primary,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: value == false
                                    ? AppColors.borderColor
                                    : AppColors.primary,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: value == false
                                    ? AppColors.borderColor
                                    : AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                    }
                    
                  },
                );
              },
            ),
            30.h.hg,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                AppTexts.unvan,
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                  color: AppColors.secondary,
                ),
              ),
            ),
            15.h.hg,
            Consumer<ProfileImageNotifier>(
              builder: (context, state, child) {
                return ValueListenableBuilder(
                  valueListenable: edit,
                  builder: (context, value, child) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: TextField(
                          maxLines: 1,
                          enabled: value,
                          decoration: InputDecoration(
                            hint: Text(
                              state.unvantitle,
                              style: GoogleFonts.montserrat(
                                color: AppColors.disabled,
                                fontWeight: FontWeight.w500,
                                fontSize: 18.sp,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: value == false
                                    ? AppColors.borderColor
                                    : AppColors.primary,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: value == false
                                    ? AppColors.borderColor
                                    : AppColors.primary,
                              ),
                            ),
                            enabled: false,
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: value == false
                                    ? AppColors.borderColor
                                    : AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            30.h.hg,
            ValueListenableBuilder(
              valueListenable: edit,
              builder: (context, value, child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: value == false
                      ? SecondaryButton(
                          text: AppTexts.redakteet,
                          disabled: false,
                          ontap: () {
                            edit.value = true;
                          },
                        )
                      : PrimaryButton(
                          text: AppTexts.yaddasaxla,
                          disabled: false,
                          ontap: () {
                            if (magazaadicontroller.text.isNotEmpty &&
                                fullnamecontroller.text.isNotEmpty) {
                              getIt<WelcomeNotifier>().change();
                              getIt<ProfileImageNotifier>()
                                ..changeStoreName(magazaadicontroller.text)
                                ..changeFullName(fullnamecontroller.text);
                              edit.value = false;
                            } else {
                              edit.value = false;
                            }
                            magazaadicontroller.clear();
                            fullnamecontroller.clear();
                          },
                        ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _cameraorphotosdialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          content: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              InkWell(
                onTap: () {
                  context.pop();
                  _checkCameraPermission();
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.camera, color: AppColors.secondary),
                    Text("Kamera"),
                  ],
                ),
              ),
              InkWell(
                onTap: () {
                  context.pop();
                  _checkPermission();
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.photo_album, color: AppColors.secondary),
                    Text("Qalereya"),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _checkCameraPermission() async {
    File? imageFile;
    final picker = ImagePicker();

    var status = await Permission.camera.request();
    if (status.isGranted) {
      final pickedImage = await picker.pickImage(source: ImageSource.camera);
      if (pickedImage != null) {
        final dir = await getTemporaryDirectory();
        final targetPath =
            "${dir.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg";

        final compressed = await FlutterImageCompress.compressAndGetFile(
          pickedImage.path,
          targetPath,
          quality: 50,
        );

        imageFile = compressed != null
            ? File(compressed.path)
            : File(pickedImage.path);
        getIt<ProfileImageNotifier>().changePhoto(imageFile);
      }
    } else if (status.isDenied) {
      await Permission.photos.request();
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
  }

  Future<void> _checkPermission() async {
    final File? imageFile;
    var status = await Permission.photos.request();
    final picker = ImagePicker();

    if (status.isGranted) {
      final pickedImage = await picker.pickImage(source: ImageSource.gallery);
      if (pickedImage != null) {
        final dir = await getTemporaryDirectory();
        final targetPath =
            "${dir.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg";

        final compressed = await FlutterImageCompress.compressAndGetFile(
          pickedImage.path,
          targetPath,
          quality: 50,
        );

        imageFile = compressed != null
            ? File(compressed.path)
            : File(pickedImage.path);
        getIt<ProfileImageNotifier>().changePhoto(imageFile);
      }
    } else if (status.isDenied) {
      await Permission.photos.request();
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
  }

  Widget _buildInfoRow({
    Icon? icon,
    String? title,
    bool? active,
    TextEditingController? controller,
  }) {
    return ValueListenableBuilder(
      valueListenable: edit,
      builder: (context, value, child) {
        if (value == false) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(width: 1, color: AppColors.primary),
                    color: AppColors.background,
                  ),
                  child: icon,
                ),
                16.w.wd,
                Expanded(
                  child: Text(
                    title!,
                    style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.w500,
                      fontSize: 20.sp,
                      color: active == null
                          ? AppColors.disabled
                          : AppColors.secondary,
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(width: 1, color: AppColors.primary),
                    color: AppColors.background,
                  ),
                  child: icon,
                ),
                16.w.wd,
                Expanded(
                  child: SizedBox(
                    height: 40.h,
                    child: TextField(
                      keyboardType: title!.startsWith("+") == true
                          ? TextInputType.number
                          : TextInputType.text,
                      inputFormatters: title.startsWith("+") == true
                          ? [
                              FilteringTextInputFormatter.digitsOnly,
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^$|^[1-9][0-9]*$'),
                              ),
                            ]
                          : null,
                      maxLength: title.startsWith("+") == true ? 9 : null,
                      buildCounter:
                          (
                            context, {
                            required currentLength,
                            required isFocused,
                            required maxLength,
                          }) => null,
                      controller: controller,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.only(left: 5),
                        hintText: title,
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: AppColors.borderColor,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: AppColors.borderColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }
      },
    );
  }
}
