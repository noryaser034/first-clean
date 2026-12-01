import 'package:flutter/painting.dart';

abstract final class AppRadius {
  static const checkbox = BorderRadius.all(Radius.circular(6));
  static const iconTileSmall = BorderRadius.all(Radius.circular(10));
  static const iconTile = BorderRadius.all(Radius.circular(14));
  static const tag = BorderRadius.all(Radius.circular(11));
  static const segmentThumb = BorderRadius.all(Radius.circular(11));
  static const segmentThumbDense = BorderRadius.all(Radius.circular(9));
  static const sheet = BorderRadius.vertical(top: Radius.circular(24));
  static const segmentTrack = BorderRadius.all(Radius.circular(14));
  static const field = BorderRadius.all(Radius.circular(12));
  static const fieldInnerLeft = BorderRadius.horizontal(
    left: Radius.circular(10.8),
  );
  static const badge = BorderRadius.all(Radius.circular(12));
  static const button = BorderRadius.all(Radius.circular(14));
  static const card = BorderRadius.all(Radius.circular(16));
  static const addressCard = BorderRadius.all(Radius.circular(14));
  static const addressHero = BorderRadius.all(Radius.circular(18));
  static const banner = BorderRadius.all(Radius.circular(20));
  static const hero = BorderRadius.all(Radius.circular(24));
  static const searchField = BorderRadius.all(Radius.circular(14));
  static const countBadge = BorderRadius.all(Radius.circular(9));
  static const promoCode = BorderRadius.all(Radius.circular(13));
  static const addLine = BorderRadius.all(Radius.circular(9));
  static const fab = BorderRadius.all(Radius.circular(26));
  static const chip = BorderRadius.all(Radius.circular(16));
  static const stepper = BorderRadius.all(Radius.circular(18));
}
