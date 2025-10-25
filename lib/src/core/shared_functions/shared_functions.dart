import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:Pitstop_Partner/src/core/shared/image_sheet.dart';


class SharedFunctions {
  SharedFunctions._();

  static Future<XFile?> openCamera() async {
    final XFile? image = await ImagePicker().pickImage(source: ImageSource.camera);
    if (image != null) {
      return image;
    } else {
      return null;
    }
  }

  static Future<String> requestCameraPermission() async {
    final PermissionStatus status = await Permission.camera.request();
    if (status.isDenied) {
      return 'denied';
    } else if (status.isPermanentlyDenied) {
      return 'permanentlyDenied';
    } else {
      return 'allowed';
    }
  }

  static Future<String> requestPermission() async {
    final PermissionStatus status = await Permission.photos.request();

    if (status.isDenied) {
      return 'denied';
    } else if(status.isPermanentlyDenied) {
      return 'permanentlyDenied';
    } else {
      return 'allowed';
    }
  }

  static Future<List<AssetEntity>?> loadImages() async {
    List<AssetEntity> images = [];

    final paths = await PhotoManager.getAssetPathList(
      type: RequestType.image,
      onlyAll: true,
    );

    final AssetPathEntity allPath = paths.first;
    images = await allPath.getAssetListPaged(page: 0, size: await allPath.assetCountAsync);

    return images;

  }

  static void showSheet(BuildContext context, List<AssetEntity> images) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return ImageSheet(images: images,);
      },
    );
  }
}
