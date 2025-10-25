import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';

class GallerySheet extends StatelessWidget {
  const GallerySheet({super.key, required this.images});
  final List<AssetEntity>? images;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      maxChildSize: 1,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40),
              topRight: Radius.circular(40),
            ),
          ),
          child: GridView.builder(
            itemCount: images!.length,
            controller: scrollController,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              crossAxisCount: 3,
            ),
            itemBuilder: (context, index) {
              return Container(
                color: Colors.red,
                child: FutureBuilder(
                  future: images![index].thumbnailDataWithSize(
                    const ThumbnailSize(200, 200),
                  ),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.done &&
                        snapshot.data != null) {
                      return Image.memory(snapshot.data!, fit: BoxFit.cover);
                    }
                    return Container(color: AppColors.disabled,);
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}
