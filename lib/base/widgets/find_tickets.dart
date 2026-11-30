import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';

class FindTickets extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const FindTickets({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color(0xD91130CE),
        ),
        child: Center(
          child: Text(
            text,
            style: AppStyles.headlineStyle3.copyWith(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
