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
  {
    'from': {'code': 'DXB', 'name': 'Dubai'},
    'to': {'code': 'PAR', 'name': 'Paris'},
    'flying_time': '7H 15M',
    'date': '22 MAY',
    'departure_time': '11:30 PM',
    'number': 67,
  },
];

List<Map<String, dynamic>> hotelList = [
  {
    'image': AppMedia.london,
    'place': 'Open Space',
    'destination': 'London',
    'price': 25,
    'info': 'Big Ben, the Thames and Hyde Park nearby.',
  },
  {
    'image': AppMedia.shanghai,
    'place': 'Global Will',
    'destination': 'Shanghai',
    'price': 40,
    'info': 'Skyline views of the Bund and Pudong.',
  },
  {
    'image': AppMedia.newYork,
    'place': 'City Lights',
    'destination': 'New York',
    'price': 55,
    'info': 'Times Square and Central Park at your door.',
  },
  {
    'image': AppMedia.dubai,
    'place': 'Tallest Building',
    'destination': 'Dubai',
    'price': 68,
    'info': 'Stay beside Burj Khalifa and Dubai Mall.',
  },
];
