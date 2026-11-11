import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/media.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';
import 'package:lab2_flutter_gui/base/widgets/app_double_text.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          const SizedBox(height: 40),
          Text(
            'What are\nyou looking for?',
            style: AppStyles.headlineStyle1.copyWith(fontSize: 32),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(3.5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: const Color(0xFFF4F6FD),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Center(
                      child: Text(
                        'Airline tickets',
                        style: AppStyles.headlineStyle4.copyWith(
                          color: AppStyles.textColor,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Center(
                      child: Text('Hotels', style: AppStyles.headlineStyle4),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: const Row(
              children: [
                Icon(Icons.flight_takeoff_rounded, color: Color(0xFFBFC2DF)),
                SizedBox(width: 10),
                Text('Departure'),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: const Row(
              children: [
                Icon(Icons.flight_land_rounded, color: Color(0xFFBFC2DF)),
                SizedBox(width: 10),
                Text('Arrival'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: const Color(0xD91130CE),
            ),
            child: Center(
              child: Text(
                'Find tickets',
                style: AppStyles.headlineStyle3.copyWith(color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 40),
          const AppDoubleText(
            bigText: 'Upcoming Flights',
            smallText: 'View all',
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  height: 210,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: const Color(0xFFF37B67),
                    image: const DecorationImage(
                      image: AssetImage(AppMedia.london),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Color(0x66F37B67),
                        BlendMode.srcATop,
                      ),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'London',
                        style: AppStyles.headlineStyle2.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'NYC → LDN · 8H 30M\nBig Ben, Tower Bridge and the London Eye.',
                        style: AppStyles.headlineStyle4.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  height: 210,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: const Color(0xFFF37B67),
                    image: const DecorationImage(
                      image: AssetImage(AppMedia.shanghai),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Color(0x66F37B67),
                        BlendMode.srcATop,
                      ),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Shanghai',
                        style: AppStyles.headlineStyle2.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'DK → SH · 4H 20M\nThe Bund skyline and Pudong lights.',
                        style: AppStyles.headlineStyle4.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Center(
            child: Container(
              width: size.width * 0.5,
              height: 140,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: const Color(0xFF526799),
                image: const DecorationImage(
                  image: AssetImage(AppMedia.newYork),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Color(0x66526799),
                    BlendMode.srcATop,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'New York',
                    style: AppStyles.headlineStyle2.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '20% off early booking.\nTimes Square nights await.',
                    style: AppStyles.headlineStyle4.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
