import 'package:rahhal/models/destination.dart';

/// Singleton "remote" data source. It simulates network latency so the UI can
/// show skeleton loaders. Swap it for a real API client later without touching
/// controllers or views.
class DestinationDataSource {
  DestinationDataSource._internal();
  static final DestinationDataSource _instance =
      DestinationDataSource._internal();
  factory DestinationDataSource() => _instance;

  /// Synchronous lookup used by repositories that restore saved ids.
  Destination? findSync(String id) {
    for (final d in _data) {
      if (d.id == id) return d;
    }
    return null;
  }

  List<Destination> get allSync => _data;

  Future<List<Destination>> loadAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    return _data;
  }

  static const List<Destination> _data = [
    Destination(
      id: 'petra',
      name: 'Petra',
      region: "Ma'an Governorate",
      tagline: 'The rose-red city carved in stone',
      description:
          'Walk through the narrow Siq canyon and meet the Treasury at first '
          'light. Petra was the capital of the Nabataeans and is one of the '
          'New Seven Wonders of the World, with tombs, temples and trails '
          'that take days to fully explore.',
      category: DestCategory.heritage,
      scene: SceneType.petra,
      rating: 4.9,
      reviews: 12480,
      pricePerDay: 90,
      suggestedDays: 2,
      bestSeason: 'Spring and autumn',
      bestMonths: [3, 4, 5, 9, 10, 11],
      highlights: [
        'The Treasury (Al-Khazneh)',
        'Monastery hike, 800 steps',
        'Petra by Night',
        'High Place of Sacrifice',
      ],
      lat: 30.3285,
      lon: 35.4444,
    ),
    Destination(
      id: 'wadi-rum',
      name: 'Wadi Rum',
      region: 'Aqaba Governorate',
      tagline: 'The Valley of the Moon',
      description:
          'A vast desert of red sand and towering sandstone mesas. Cross it '
          'by jeep or camel, sleep in a Bedouin camp under a sky full of '
          'stars and drink sweet tea by the fire.',
      category: DestCategory.adventure,
      scene: SceneType.desert,
      rating: 4.9,
      reviews: 9320,
      pricePerDay: 75,
      suggestedDays: 2,
      bestSeason: 'Spring and autumn',
      bestMonths: [3, 4, 5, 10, 11],
      highlights: [
        'Jeep tour at sunset',
        'Overnight in a Bedouin camp',
        'Lawrence\'s Spring',
        'Stargazing',
      ],
      lat: 29.5766,
      lon: 35.4200,
    ),
    Destination(
      id: 'dead-sea',
      name: 'Dead Sea',
      region: 'Jordan Valley',
      tagline: 'The lowest point on Earth',
      description:
          'Float effortlessly on mineral-rich water 430 metres below sea '
          'level. Cover yourself in black mud, then unwind at a spa with a '
          'view across the water to the hills of Palestine.',
      category: DestCategory.relax,
      scene: SceneType.deadSea,
      rating: 4.7,
      reviews: 8110,
      pricePerDay: 80,
      suggestedDays: 1,
      bestSeason: 'Winter to spring',
      bestMonths: [1, 2, 3, 4, 5, 10, 11, 12],
      highlights: [
        'Float on the water',
        'Mineral mud treatment',
        'Sunset from the shore',
        'Spa resorts',
      ],
      lat: 31.5590,
      lon: 35.4732,
    ),
    Destination(
      id: 'jerash',
      name: 'Jerash',
      region: 'Jerash Governorate',
      tagline: 'Rome of the Middle East',
      description:
          'One of the best preserved Roman provincial cities in the world. '
          'Stroll the colonnaded street, sit in the oval plaza and catch a '
          'show at the South Theatre.',
      category: DestCategory.heritage,
      scene: SceneType.jerash,
      rating: 4.6,
      reviews: 5240,
      pricePerDay: 40,
      suggestedDays: 1,
      bestSeason: 'Spring',
      bestMonths: [3, 4, 5, 10],
      highlights: [
        "Hadrian's Arch",
        'Oval Plaza',
        'Colonnaded Cardo',
        'Temple of Artemis',
      ],
      lat: 32.2811,
      lon: 35.8997,
    ),
    Destination(
      id: 'ajloun',
      name: 'Ajloun',
      region: 'Ajloun Governorate',
      tagline: 'Green hills and a crusader-era castle',
      description:
          'Pine forests, olive groves and a 12th century hilltop castle with '
          'views reaching the Jordan Valley. A calm escape from the city and '
          'a perfect place for a day of hiking.',
      category: DestCategory.nature,
      scene: SceneType.castle,
      rating: 4.6,
      reviews: 3120,
      pricePerDay: 35,
      suggestedDays: 1,
      bestSeason: 'Spring to autumn',
      bestMonths: [4, 5, 6, 9, 10],
      highlights: [
        'Ajloun Castle',
        'Ajloun Forest Reserve',
        'Soap House workshop',
        'Forest hiking trails',
      ],
      lat: 32.3326,
      lon: 35.7519,
    ),
    Destination(
      id: 'amman',
      name: 'Amman',
      region: 'Capital Governorate',
      tagline: 'The white city of seven hills',
      description:
          'A modern capital with ancient roots. Start with the Citadel, '
          'wander down to the Roman Theatre, eat knafeh in the old downtown '
          'and end the day on the cafes of Rainbow Street.',
      category: DestCategory.city,
      scene: SceneType.city,
      rating: 4.5,
      reviews: 7400,
      pricePerDay: 60,
      suggestedDays: 2,
      bestSeason: 'Spring and autumn',
      bestMonths: [4, 5, 6, 9, 10],
      highlights: [
        'Amman Citadel',
        'Roman Theatre',
        'Rainbow Street',
        'Downtown souks and knafeh',
      ],
      lat: 31.9454,
      lon: 35.9284,
    ),
    Destination(
      id: 'aqaba',
      name: 'Aqaba',
      region: 'Aqaba Governorate',
      tagline: 'Diving into the Red Sea',
      description:
          "Jordan's only seaside city. Snorkel over vibrant coral reefs, "
          'dive famous wrecks and watch the sun set behind the mountains '
          'across the gulf.',
      category: DestCategory.relax,
      scene: SceneType.coast,
      rating: 4.7,
      reviews: 6200,
      pricePerDay: 70,
      suggestedDays: 2,
      bestSeason: 'Autumn to spring',
      bestMonths: [3, 4, 5, 10, 11, 12],
      highlights: [
        'Coral reef snorkeling',
        'Cedar Pride wreck dive',
        'Glass-bottom boat',
        'Sunset on the corniche',
      ],
      lat: 29.5321,
      lon: 35.0063,
    ),
    Destination(
      id: 'umm-qais',
      name: 'Umm Qais',
      region: 'Irbid Governorate',
      tagline: 'Ruins above the Sea of Galilee',
      description: 'The ancient Greco-Roman city of Gadara sits on a ridge with sweeping views of the Sea of Galilee, the Golan Heights and the Yarmouk valley. Walk the black basalt theatre, the colonnaded street and the Ottoman village.',
      category: DestCategory.heritage,
      scene: SceneType.jerash,
      rating: 4.7,
      reviews: 5100,
      pricePerDay: 55,
      suggestedDays: 1,
      bestSeason: 'Spring and autumn',
      bestMonths: [3, 4, 5, 10, 11],
      highlights: ['Gadara basalt theatre', 'Colonnaded Decumanus', 'Sunset over the Sea of Galilee', 'Ottoman village museum'],
      lat: 32.6544,
      lon: 35.6817,
    ),
    Destination(
      id: 'salt',
      name: 'As-Salt',
      region: 'Balqa Governorate',
      tagline: 'The gentle old town',
      description: 'A UNESCO-listed hill town with golden Ottoman stone houses, steep stairways and lively markets. A relaxed day trip from Amman.',
      category: DestCategory.heritage,
      scene: SceneType.city,
      rating: 4.5,
      reviews: 2800,
      pricePerDay: 40,
      suggestedDays: 1,
      bestSeason: 'Spring and autumn',
      bestMonths: [3, 4, 5, 10, 11],
      highlights: ['Old town stone houses', 'Salt Historical Museum', 'Abu Jaber Museum', 'Local souk'],
      lat: 32.0392,
      lon: 35.7272,
    ),
    Destination(
      id: 'main-springs',
      name: "Ma'in Hot Springs",
      region: 'Madaba Governorate',
      tagline: 'Waterfalls of hot spring water',
      description: 'A mineral-rich oasis of hot waterfalls and thermal pools in a green valley near the Dead Sea. Soak, relax and enjoy the spa.',
      category: DestCategory.relax,
      scene: SceneType.deadSea,
      rating: 4.6,
      reviews: 3000,
      pricePerDay: 70,
      suggestedDays: 1,
      bestSeason: 'Autumn to spring',
      bestMonths: [10, 11, 12, 1, 2, 3, 4],
      highlights: ['Hot waterfalls', 'Thermal pools', 'Spa treatments', 'Valley views'],
      lat: 31.66,
      lon: 35.63,
    ),
  ];
}
