import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';
import 'package:lab2_flutter_gui/base/utils/app_json.dart';
import 'package:lab2_flutter_gui/base/utils/app_routes.dart';

class HotelGridView extends StatelessWidget {
  const HotelGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      appBar: AppBar(
        title: const Text('Hotels'),
        backgroundColor: AppStyles.bgColor,
        elevation: 0,
        foregroundColor: AppStyles.textColor,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: GridView.builder(
          key: const Key('hotel-grid'),
          itemCount: hotelList.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final hotel = hotelList[index];
            return GestureDetector(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.hotelDetail,
                  arguments: {'index': index},
                );
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 6,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          hotel['image'],
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      hotel['place'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.headlineStyle3,
                    ),
                    Text(
                      hotel['destination'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.headlineStyle4,
                    ),
                    Text(
                      '\$${hotel['price']} / night',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.headlineStyle3.copyWith(color: AppStyles.primaryColor),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
