import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/profile/presentation/widgets/custom_list_item.dart';

class EditSheet extends StatelessWidget {
  const EditSheet({super.key, required this.items, required this.flag});
  final String flag;
  final List<dynamic> items;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 1,
            minChildSize: 1,
            maxChildSize: 1,
            builder: (context, scrollController) {
              return Column(
                children: [
                  5.h.hg,
                  
                  5.h.hg,
                  Divider(height: 1, color: AppColors.disabled),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        return CustomListItem(
                          items: items,
                          index: index,
                          flag: flag
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          );
  }

  
}
