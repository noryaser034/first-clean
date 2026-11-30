import 'package:flutter/painting.dart';

abstract final class AppRadius {
  static const checkbox = BorderRadius.all(Radius.circular(6));
  static const iconTileSmall = BorderRadius.all(Radius.circular(10));
  static const iconTile = BorderRadius.all(Radius.circular(14));
  static const tag = BorderRadius.all(Radius.circular(11));
  static const segmentThumb = BorderRadius.all(Radius.circular(11));
  static const segmentTrack = BorderRadius.all(Radius.circular(14));
  static const field = BorderRadius.all(Radius.circular(12));
  static const fieldInnerLeft = BorderRadius.horizontal(
    left: Radius.circular(10.8),
  );
  static const badge = BorderRadius.all(Radius.circular(12));
  static const button = BorderRadius.all(Radius.circular(14));
  static const card = BorderRadius.all(Radius.circular(16));
  static const chip = BorderRadius.all(Radius.circular(16));
  static const switchTrack = BorderRadius.all(Radius.circular(13));
  static const stepper = BorderRadius.all(Radius.circular(18));
}
