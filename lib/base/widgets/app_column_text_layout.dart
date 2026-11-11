import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';

class AppColumnTextLayout extends StatelessWidget {
  final String topText;
  final String bottomText;
  final CrossAxisAlignment alignment;

  const AppColumnTextLayout({
    super.key,
    required this.topText,
    required this.bottomText,
    required this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          topText,
          style: AppStyles.headlineStyle3.copyWith(color: Colors.white),
        ),
        const SizedBox(height: 5),
        Text(
          bottomText,
          style: AppStyles.headlineStyle4.copyWith(color: Colors.white),
        ),
      ],
    );
  }
}
