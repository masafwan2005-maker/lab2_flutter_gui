import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';
import 'package:lab2_flutter_gui/base/widgets/app_column_text_layout.dart';
import 'package:lab2_flutter_gui/base/widgets/app_layout_builder_widget.dart';
import 'package:lab2_flutter_gui/base/widgets/big_circle.dart';
import 'package:lab2_flutter_gui/base/widgets/big_dot.dart';

class TicketView extends StatelessWidget {
  final Map<String, dynamic> ticket;

  const TicketView({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      width: size.width * 0.85,
      child: Container(
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppStyles.ticketBlue,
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
                        style: AppStyles.headlineStyle3.copyWith(color: Colors.white),
                      ),
                      const Spacer(),
                      const BigDot(),
                      Expanded(
                        child: Stack(
                          children: [
                            const SizedBox(
                              height: 24,
                              child: AppLayoutBuilderWidget(randomDivider: 6),
                            ),
                            Center(
                              // 1.57 rad ≈ 90° so the plane icon points along the route.
                              child: Transform.rotate(
                                angle: 1.57,
                                child: const Icon(
                                  Icons.local_airport_rounded,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const BigDot(),
                      const Spacer(),
                      Text(
                        ticket['to']['code'],
                        style: AppStyles.headlineStyle3.copyWith(color: Colors.white),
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
                          style: AppStyles.headlineStyle4.copyWith(color: Colors.white),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        ticket['flying_time'],
                        style: AppStyles.headlineStyle4.copyWith(color: Colors.white),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: 100,
                        child: Text(
                          ticket['to']['name'],
                          textAlign: TextAlign.end,
                          style: AppStyles.headlineStyle4.copyWith(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              color: AppStyles.ticketOrange,
              child: const Row(
                children: [
                  BigCircle(isRight: false),
                  Expanded(child: AppLayoutBuilderWidget(randomDivider: 16, width: 6)),
                  BigCircle(isRight: true),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppStyles.ticketOrange,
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
                  ),
                  AppColumnTextLayout(
                    topText: ticket['departure_time'],
                    bottomText: 'Departure time',
                    alignment: CrossAxisAlignment.center,
                  ),
                  AppColumnTextLayout(
                    topText: ticket['number'].toString(),
                    bottomText: 'Number',
                    alignment: CrossAxisAlignment.end,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
