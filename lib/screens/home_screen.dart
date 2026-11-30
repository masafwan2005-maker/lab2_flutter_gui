import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/media.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';
import 'package:lab2_flutter_gui/base/utils/app_json.dart';
import 'package:lab2_flutter_gui/base/utils/app_routes.dart';
import 'package:lab2_flutter_gui/base/widgets/app_double_text.dart';
import 'package:lab2_flutter_gui/base/widgets/hotel_view.dart';
import 'package:lab2_flutter_gui/base/widgets/ticket_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: ListView(
        children: [
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Good morning', style: AppStyles.headlineStyle3),
                        const SizedBox(height: 5),
                        Text('Book Tickets', style: AppStyles.headlineStyle1),
                      ],
                    ),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: const DecorationImage(
                          image: AssetImage(AppMedia.logo),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color(0xFFF4F6FD),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        FluentIcons.search_24_regular,
                        color: Color(0xFFBFC205),
                      ),
                      SizedBox(width: 8),
                      Text('Search'),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                AppDoubleText(
                  bigText: 'Upcoming Flights',
                  smallText: 'View all',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.allTickets);
                  },
                ),
                const SizedBox(height: 20),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ticketList.take(2).map((ticket) {
                      final index = ticketList.indexOf(ticket);
                      return GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.ticketScreen,
                            arguments: {'index': index},
                          );
                        },
                        child: TicketView(ticket: ticket),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 20),
                AppDoubleText(
                  bigText: 'Hotels',
                  smallText: 'View all',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.hotelGrid);
                  },
                ),
                const SizedBox(height: 20),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (var i = 0; i < hotelList.length; i++)
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.hotelDetail,
                              arguments: {'index': i},
                            );
                          },
                          child: HotelView(hotel: hotelList[i]),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
