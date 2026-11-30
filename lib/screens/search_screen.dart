import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';
import 'package:lab2_flutter_gui/base/utils/app_routes.dart';
import 'package:lab2_flutter_gui/base/widgets/app_double_text.dart';
import 'package:lab2_flutter_gui/base/widgets/app_text_icon.dart';
import 'package:lab2_flutter_gui/base/widgets/app_ticket_tabs.dart';
import 'package:lab2_flutter_gui/base/widgets/find_tickets.dart';
import 'package:lab2_flutter_gui/base/widgets/ticket_promotion.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  int _selectedTab = 0;

  bool get _isFlights => _selectedTab == 0;

  @override
  Widget build(BuildContext context) {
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
          AppTicketTabs(
            key: const Key('search-category-tabs'),
            firstTab: 'Airline tickets',
            secondTab: 'Hotels',
            selectedIndex: _selectedTab,
            onChanged: (index) => setState(() => _selectedTab = index),
          ),
          const SizedBox(height: 25),
          AppTextIcon(
            icon: _isFlights ? Icons.flight_takeoff_rounded : Icons.location_city_rounded,
            text: _isFlights ? 'Departure' : 'City',
          ),
          const SizedBox(height: 15),
          AppTextIcon(
            icon: _isFlights ? Icons.flight_land_rounded : Icons.calendar_month_rounded,
            text: _isFlights ? 'Arrival' : 'Check-in date',
          ),
          const SizedBox(height: 20),
          FindTickets(
            key: Key(_isFlights ? 'find-tickets' : 'find-hotels'),
            text: _isFlights ? 'Find Tickets' : 'Find Hotels',
            onTap: () {
              Navigator.pushNamed(
                context,
                _isFlights ? AppRoutes.allTickets : AppRoutes.hotelGrid,
              );
            },
          ),
          const SizedBox(height: 40),
          AppDoubleText(
            bigText: _isFlights ? 'Upcoming Flights' : 'Popular Stays',
            smallText: 'View all',
            onTap: () {
              Navigator.pushNamed(
                context,
                _isFlights ? AppRoutes.allTickets : AppRoutes.hotelGrid,
              );
            },
          ),
          const SizedBox(height: 20),
          const TicketPromotion(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
