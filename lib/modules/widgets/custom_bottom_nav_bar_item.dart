import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class CustomBottomNavBarItem extends StatelessWidget {
  final bool isSelected;

  final String icnPath;

  const CustomBottomNavBarItem({
    super.key,
    required this.icnPath,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(66),
        color: isSelected ? AppColors.secondaryColor.withOpacity(0.6) : null,
      ),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: ImageIcon(AssetImage(icnPath)),
    );
  }
}
