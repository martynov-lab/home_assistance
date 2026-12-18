import 'package:flutter/material.dart';

/// Elevation levels: e1 cards, e2 raised surfaces.
@immutable
class AppShadows extends ThemeExtension<AppShadows> {
  const AppShadows({required this.e1, required this.e2});

  final List<BoxShadow> e1;
  final List<BoxShadow> e2;

  static const AppShadows light = AppShadows(
    e1: [
      BoxShadow(color: Color(0x120F1B24), blurRadius: 12, offset: Offset(0, 4)),
    ],
    e2: [
      BoxShadow(
        color: Color(0x1F0F1B24),
        blurRadius: 28,
        offset: Offset(0, 12),
      ),
    ],
  );

  static const AppShadows dark = AppShadows(
    e1: [
      BoxShadow(color: Color(0x59000000), blurRadius: 12, offset: Offset(0, 4)),
    ],
    e2: [
      BoxShadow(
        color: Color(0x73000000),
        blurRadius: 30,
        offset: Offset(0, 12),
      ),
    ],
  );

  @override
  AppShadows copyWith({List<BoxShadow>? e1, List<BoxShadow>? e2}) =>
      AppShadows(e1: e1 ?? this.e1, e2: e2 ?? this.e2);

  @override
  AppShadows lerp(ThemeExtension<AppShadows>? other, double t) {
    if (other is! AppShadows) return this;
    return AppShadows(
      e1: BoxShadow.lerpList(e1, other.e1, t)!,
      e2: BoxShadow.lerpList(e2, other.e2, t)!,
    );
  }
}
