import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';

class AppDoubleText extends StatelessWidget {
  final String bigText;
  final String smallText;
  final VoidCallback? onTap;

  const AppDoubleText({
    super.key,
    required this.bigText,
    required this.smallText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(bigText, style: AppStyles.headlineStyle2),
        InkWell(
          onTap: onTap,
          child: Text(
            smallText,
            // copyWith clones a TextStyle and overrides only the listed fields.
            style: AppStyles.headlineStyle2.copyWith(color: AppStyles.primaryColor),
          ),
        ),
      ],
    );
  }
}
