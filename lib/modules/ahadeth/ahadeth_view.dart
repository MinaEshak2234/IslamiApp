import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';

class AhadethView extends StatelessWidget {
  const AhadethView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.ahadethBg),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
