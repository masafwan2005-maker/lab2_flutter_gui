import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/media.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';
import 'package:lab2_flutter_gui/base/utils/app_json.dart';

class HotelDetail extends StatefulWidget {
  const HotelDetail({super.key});

  @override
  State<HotelDetail> createState() => _HotelDetailState();
}

class _HotelDetailState extends State<HotelDetail> {
  int _index = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments;
    if (args is Map && args['index'] is int) {
      _index = args['index'] as int;
    }
  }

  @override
  Widget build(BuildContext context) {
    final hotel = hotelList[_index.clamp(0, hotelList.length - 1)];
    final photos = [
      hotel['image'] as String,
      AppMedia.hotelRoom,
      AppMedia.planeSet,
      AppMedia.dubai,
    ];

    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: CustomScrollView(
        key: const Key('hotel-detail-scroll'),
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppStyles.primaryColor,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: GestureDetector(
                key: const Key('hotel-back'),
                onTap: () => Navigator.pop(context),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.arrow_back, color: Colors.black),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                hotel['destination'],
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              background: Image.asset(
                hotel['image'],
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(hotel['place'], style: AppStyles.headlineStyle1),
                    const SizedBox(height: 6),
                    Text(
                      '\$${hotel['price']} / night',
                      style: AppStyles.headlineStyle2.copyWith(color: AppStyles.primaryColor),
                    ),
                    const SizedBox(height: 16),
                    Text('About this stay', style: AppStyles.headlineStyle2),
                    const SizedBox(height: 8),
                    Text(hotel['info'], style: AppStyles.headlineStyle3),
                    const SizedBox(height: 20),
                    Text('Features', style: AppStyles.headlineStyle2),
                    const SizedBox(height: 12),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _Feature(icon: Icons.wifi, label: 'Wi-Fi'),
                        _Feature(icon: Icons.free_breakfast, label: 'Breakfast'),
                        _Feature(icon: Icons.pool, label: 'Pool'),
                        _Feature(icon: Icons.local_parking, label: 'Parking'),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text('Photos', style: AppStyles.headlineStyle2),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 120,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: photos.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              photos[index],
                              width: 160,
                              height: 120,
                              fit: BoxFit.cover,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class _Feature extends StatelessWidget {
  final IconData icon;
  final String label;

  const _Feature({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(icon, color: AppStyles.primaryColor),
        ),
        const SizedBox(height: 6),
        Text(label, style: AppStyles.headlineStyle4),
      ],
    );
  }
}
