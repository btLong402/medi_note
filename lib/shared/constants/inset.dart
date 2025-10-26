import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';

/// Global spacing & padding constants.
/// Dùng cho toàn bộ app để đảm bảo consistent spacing system.
class Insets {
  const Insets._();

  // Gaps (for vertical/horizontal spacing)
  static const g0 = Gap(0);
  static const g4 = Gap(4);
  static const g6 = Gap(6);
  static const g8 = Gap(8);
  static const g10 = Gap(10);
  static const g12 = Gap(12);
  static const g14 = Gap(14);
  static const g16 = Gap(16);
  static const g20 = Gap(20);
  static const g24 = Gap(24);
  static const g28 = Gap(28);
  static const g32 = Gap(32);
  static const g36 = Gap(36);
  static const g40 = Gap(40);
  static const g44 = Gap(44);

  // Common paddings
  static const input = EdgeInsets.symmetric(horizontal: 10, vertical: 8);

  static const screen = EdgeInsets.all(16);
  static const card = EdgeInsets.all(12);

  static const h16v8 = EdgeInsets.symmetric(horizontal: 16, vertical: 8);
}
