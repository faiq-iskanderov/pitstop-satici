import 'package:flutter/material.dart';

extension SpaceExtension on num {
  SizedBox get wd => SizedBox(width: toDouble(),);
  SizedBox get hg => SizedBox(height: toDouble(),);
}