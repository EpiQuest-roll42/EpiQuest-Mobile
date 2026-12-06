// ignored so it's clear where `length` is coming from
// ignore_for_file: unnecessary_this

import 'package:flutter/widgets.dart';

extension WidgetList on List<Widget> {
  /// Adds a [SizedBox] with width/height (depending on [direction])
  /// set to [spacing] between each [Widget] of the list
  List<Widget> addSpacing(double spacing, Axis direction) {
    final widgetsWithSpacing = <Widget>[];

    for (var i = 0; i < this.length; i++) {
      widgetsWithSpacing.add(this[i]);
      if (i == this.length - 1) {
        break;
      }

      if (direction == Axis.horizontal) {
        widgetsWithSpacing.add(SizedBox(width: spacing));
      } else {
        widgetsWithSpacing.add(SizedBox(height: spacing));
      }
    }
    return widgetsWithSpacing;
  }
}
