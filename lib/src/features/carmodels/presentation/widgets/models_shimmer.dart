import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ModelsShimmer extends StatelessWidget {
  const ModelsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        child: ListTile(
                          title: Container(
                            width: double.infinity,
                            height: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    );
  }
}