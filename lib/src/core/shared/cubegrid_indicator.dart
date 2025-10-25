import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class CubegridIndicator extends StatelessWidget {
  const CubegridIndicator({super.key, required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Center(child: SpinKitCubeGrid(color: color));
  }
}