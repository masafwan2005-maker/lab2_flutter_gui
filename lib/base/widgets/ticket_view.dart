import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';
import 'package:lab2_flutter_gui/base/widgets/app_column_text_layout.dart';
import 'package:lab2_flutter_gui/base/widgets/app_layout_builder_widget.dart';
import 'package:lab2_flutter_gui/base/widgets/big_circle.dart';
import 'package:lab2_flutter_gui/base/widgets/big_dot.dart';

class TicketView extends StatelessWidget {
  final Map<String, dynamic> ticket;
  final bool isColor;
  final bool isUpcoming;
  final bool wholeScreen;

  const TicketView({
    super.key,
    required this.ticket,
    this.isColor = false,
    this.isUpcoming = true,
    this.wholeScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final primary = isColor
        ? Colors.white
        : (isUpcoming ? AppStyles.ticketBlue : AppStyles.primaryColor);
    final secondary = isColor
        ? Colors.white
        : (isUpcoming ? AppStyles.ticketOrange : const Color(0xFF8D8D8D));
    final textColor = isColor ? AppStyles.textColor : Colors.white;
    final dashColor = isColor ? Colors.grey.shade400 : Colors.white;

    return Container(
      width: isColor
          ? null
          : (wholeScreen ? double.infinity : size.width * 0.85),
      margin: EdgeInsets.only(right: (isColor || wholeScreen) ? 0 : 16),
      child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: primary,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(21),
                  topRight: Radius.circular(21),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        ticket['from']['code'],
                        style: AppStyles.headlineStyle3.copyWith(color: textColor),
                      ),
                      const Spacer(),
                      BigDot(color: isColor ? AppStyles.ticketBlue : Colors.white),
                      Expanded(
                        child: Stack(
                          children: [
                            SizedBox(
                              height: 24,
                              child: AppLayoutBuilderWidget(
                                randomDivider: 6,
                                color: dashColor,
                              ),
                            ),
                            Center(
                              // 1.57 rad ≈ 90° so the plane icon points along the route.
                              child: Transform.rotate(
                                angle: 1.57,
                                child: Icon(
                                  Icons.local_airport_rounded,
                                  color: textColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      BigDot(color: isColor ? AppStyles.ticketBlue : Colors.white),
                      const Spacer(),
                      Text(
                        ticket['to']['code'],
                        style: AppStyles.headlineStyle3.copyWith(color: textColor),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      SizedBox(
                        width: 100,
                        child: Text(
                          ticket['from']['name'],
                          style: AppStyles.headlineStyle4.copyWith(color: textColor),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        ticket['flying_time'],
                        style: AppStyles.headlineStyle4.copyWith(color: textColor),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: 100,
                        child: Text(
                          ticket['to']['name'],
                          textAlign: TextAlign.end,
                          style: AppStyles.headlineStyle4.copyWith(color: textColor),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              color: secondary,
              child: Row(
                children: [
                  BigCircle(isRight: false, color: isColor ? AppStyles.bgColor : Colors.white),
                  Expanded(
                    child: AppLayoutBuilderWidget(
                      randomDivider: 16,
                      width: 6,
                      color: dashColor,
                    ),
                  ),
                  BigCircle(isRight: true, color: isColor ? AppStyles.bgColor : Colors.white),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: secondary,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(21),
                  bottomRight: Radius.circular(21),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppColumnTextLayout(
                    topText: ticket['date'],
                    bottomText: 'Date',
                    alignment: CrossAxisAlignment.start,
                    isColor: isColor,
                  ),
                  AppColumnTextLayout(
                    topText: ticket['departure_time'],
                    bottomText: 'Departure time',
                    alignment: CrossAxisAlignment.center,
                    isColor: isColor,
                  ),
                  AppColumnTextLayout(
                    topText: ticket['number'].toString(),
                    bottomText: 'Number',
                    alignment: CrossAxisAlignment.end,
                    isColor: isColor,
                  ),
                ],
              ),
            ),
          ],
        ),
    );
  }
}
