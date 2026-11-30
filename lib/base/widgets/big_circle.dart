import 'package:flutter/material.dart';

class BigCircle extends StatelessWidget {
  final bool isRight;
  final Color color;

  const BigCircle({super.key, required this.isRight, this.color = Colors.white});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20,
      width: 10,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          // Half-circle cutout: round the inner edge so it looks punched from the ticket.
          borderRadius: isRight
              ? const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomLeft: Radius.circular(10),
                )
              : const BorderRadius.only(
                  topRight: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
        ),
      ),
    );
  }
}
