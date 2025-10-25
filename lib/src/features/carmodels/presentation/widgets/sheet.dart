import 'package:flutter/material.dart';
import 'package:Pitstop_Partner/src/core/shared/appbar_notifier.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/entities/car_models_entity.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/widgets/carmodels_list_item.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/widgets/models_shimmer.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class Sheet extends StatelessWidget {
  const Sheet({super.key, this.isShimmer = false, required this.data});
  final List<DatumEntity>? data;
  final bool isShimmer;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      controller: getIt<AppbarNotifier>().draggableController,
                  expand: true,
                  minChildSize: 0.5,
                  maxChildSize: 1,
                  initialChildSize: 0.5,
                  builder: (context, scrollController) {
                    return Container(
                      margin: const EdgeInsets.only(top: 10),
                      padding: const EdgeInsets.only(top: 20),
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(40),
                          topRight: Radius.circular(40),
                        ),
                        color: AppColors.background,
                      ),
                      child: isShimmer == false ? ListView.builder(
                        controller: scrollController,
                        itemCount: data!.length,
                        itemBuilder: (context, index) {
                          return CarmodelsListItem(
                            brands: data!,
                            index: index,
                          );
                        },
                      ) : ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
              itemCount: 10,
              itemBuilder: (context, index) {
                return ModelsShimmer();
              },
            )
                    );
                  },
                );
  }
}