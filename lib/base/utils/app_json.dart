import 'package:lab2_flutter_gui/base/res/media.dart';

List<Map<String, dynamic>> ticketList = [
  {
    'from': {'code': 'NYC', 'name': 'New-York'},
    'to': {'code': 'LDN', 'name': 'London'},
    'flying_time': '8H 30M',
    'date': '1 MAY',
    'departure_time': '08:00 AM',
    'number': 23,
  },
  {
    'from': {'code': 'DK', 'name': 'Dhaka'},
    'to': {'code': 'SH', 'name': 'Shanghai'},
    'flying_time': '4H 20M',
    'date': '10 MAY',
    'departure_time': '09:00 AM',
    'number': 45,
  },
];

List<Map<String, dynamic>> hotelList = [
  {
    'image': AppMedia.hotelRoom,
    'place': 'Open Space',
    'destination': 'London',
    'price': 25,
  },
  {
    'image': AppMedia.hotelRoom,
    'place': 'Global Will',
    'destination': 'London',
    'price': 40,
  },
];
