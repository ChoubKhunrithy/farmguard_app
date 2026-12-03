import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class CardBox extends StatelessWidget {
  const CardBox({super.key, required this.child, this.color = AppColors.soft});
  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
      child: child,
    );
  }
}
