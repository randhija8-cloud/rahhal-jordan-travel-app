import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/models/guide.dart';

abstract class GuideRepository {
  List<GuideSection> sections();
  List<FaqItem> faqs();
}

/// Singleton holding the static editorial content of the app.
class GuideRepositoryImpl implements GuideRepository {
  GuideRepositoryImpl._internal();
  static final GuideRepositoryImpl _instance = GuideRepositoryImpl._internal();
  factory GuideRepositoryImpl() => _instance;

  static const List<GuideSection> _sections = [
    GuideSection(
      id: 'before',
      title: 'Before you go',
      icon: Icons.flight_takeoff_rounded,
      color: AppColors.terracotta,
      tips: [
        GuideTip('Visa and entry', 'Requirements depend on your nationality. Check the official government source before you book.'),
        GuideTip('Travel insurance', 'Choose a policy with medical cover, especially if you plan desert or hiking activities.'),
        GuideTip('Best seasons', 'Spring and autumn are comfortable almost everywhere. See the month guide in the toolkit.'),
      ],
    ),
    GuideSection(
      id: 'etiquette',
      title: 'Etiquette and culture',
      icon: Icons.handshake_rounded,
      color: Color(0xFF7C6BD6),
      tips: [
        GuideTip('Dress modestly', 'Covering shoulders and knees is respectful at religious and rural sites. Beachwear belongs at the beach or resort.'),
        GuideTip('Greetings', 'A warm "marhaba" goes a long way. Let a woman offer her hand first when shaking hands.'),
        GuideTip('Photography', 'Ask before photographing people, especially women and elders.'),
        GuideTip('Ramadan', 'Avoid eating and drinking in public during daylight hours. Many cafes adjust their opening times.'),
      ],
    ),
    GuideSection(
      id: 'money',
      title: 'Money and tipping',
      icon: Icons.payments_rounded,
      color: AppColors.teal,
      tips: [
        GuideTip('Currency', 'The Jordanian dinar (JD) is divided into 1,000 fils.'),
        GuideTip('Cards and cash', 'Cards are common in cities. Carry cash for small towns, souks and desert camps.'),
        GuideTip('Tipping', 'Around 10% is common in restaurants when service is not already included.'),
        GuideTip('Bargaining', 'Haggling is normal in souks, though many shops have fixed prices.'),
      ],
    ),
    GuideSection(
      id: 'around',
      title: 'Getting around',
      icon: Icons.directions_car_rounded,
      color: Color(0xFFD98324),
      tips: [
        GuideTip('Taxis and ride-hailing', 'In Amman and Aqaba, ride-hailing apps and metered taxis are the easiest option.'),
        GuideTip('Buses', 'Buses and minibuses connect the main cities. Schedules can be informal, so ask locally.'),
        GuideTip('Car rental', 'Roads between major sights are good. Drive carefully at night and watch for speed bumps.'),
        GuideTip('Tours', 'For Wadi Rum, book a licensed local guide and jeep.'),
      ],
    ),
    GuideSection(
      id: 'safety',
      title: 'Health and safety',
      icon: Icons.health_and_safety_rounded,
      color: AppColors.heart,
      tips: [
        GuideTip('Sun and water', 'Carry water and sun protection. Summer heat in the south is intense.'),
        GuideTip('Flash floods', 'In winter and spring, avoid wadis and canyons when rain is forecast.'),
        GuideTip('Emergencies', 'Save the local emergency numbers and your embassy contact before you travel.'),
      ],
    ),
    GuideSection(
      id: 'pack',
      title: 'Packing and connectivity',
      icon: Icons.backpack_rounded,
      color: AppColors.gold,
      tips: [
        GuideTip('Layers', 'Desert nights and highland winters get cold even after hot days.'),
        GuideTip('Footwear', 'Wear sturdy walking shoes for Petra and Jerash.'),
        GuideTip('SIM and eSIM', 'Local SIM or eSIM plans are easy to get. Compare them with your roaming costs.'),
      ],
    ),
  ];

  static const List<FaqItem> _faqs = [
    FaqItem('How do I add a place to my trip?', 'Open any destination and tap Add to My Trip. You can reorder stops and set the days in the My Trip tab.'),
    FaqItem('How is the budget calculated?', 'Each destination has a typical daily budget in JD. The planner multiplies it by your days and lets you change the travel style and group size.'),
    FaqItem('Are the weather and exchange rates live?', 'Not yet. This version uses sample data. A live service is on the roadmap.'),
    FaqItem('Where is my data stored?', 'Your trip, saved places, bookings and settings are saved on your device and stay after you close the app.'),
    FaqItem('How do passport stamps work?', 'Mark a destination as visited on its page or in your Passport to collect stamps and unlock badges.'),
    FaqItem('Can I book real experiences?', "Bookings in this version are a demo flow and you won't be charged."),
    FaqItem('How do I change units or currency?', 'Open Settings from the Profile tab.'),
  ];

  @override
  List<GuideSection> sections() => _sections;

  @override
  List<FaqItem> faqs() => _faqs;
}
