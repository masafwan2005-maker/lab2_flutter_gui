import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/media.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';

class TicketPromotion extends StatelessWidget {
  const TicketPromotion({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _imageCard(
              height: 210,
              image: AppMedia.london,
              tint: const Color(0x66F37B67),
              title: 'London',
              subtitle: 'NYC → LDN · 8H 30M',
              badge: 'HOT',
            )),
            const SizedBox(width: 12),
            Expanded(
              child: _imageCard(
                height: 210,
                image: AppMedia.shanghai,
                tint: const Color(0x663AB8B8),
                title: 'Shanghai',
                subtitle: 'DK → SH · 4H 20M',
                badge: 'NEW',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.center,
          child: SizedBox(
            width: size.width * 0.55,
            child: _imageCard(
              height: 150,
              image: AppMedia.newYork,
              tint: const Color(0x66526799),
              title: 'New York',
              subtitle: '20% off early booking',
              badge: '20%',
            ),
          ),
        ),
      ],
    );
  }

  Widget _imageCard({
    required double height,
    required String image,
    required Color tint,
    required String title,
    required String subtitle,
    required String badge,
  }) {
    return SizedBox(
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: AppStyles.ticketOrange,
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(tint, BlendMode.srcATop),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppStyles.headlineStyle2.copyWith(color: Colors.white)),
                const SizedBox(height: 8),
                Text(subtitle, style: AppStyles.headlineStyle4.copyWith(color: Colors.white)),
              ],
            ),
          ),
          Positioned(
            right: -6,
            top: -8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppStyles.ticketBlue,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Text(
                badge,
                style: AppStyles.headlineStyle4.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
