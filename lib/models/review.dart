class Review {
  const Review({
    required this.id,
    required this.destinationId,
    required this.author,
    required this.country,
    required this.rating,
    required this.text,
    required this.date,
    this.helpful = 0,
  });

  final String id;
  final String destinationId;
  final String author;
  final String country;
  final double rating;
  final String text;
  final DateTime date;
  final int helpful;

  Map<String, Object> toJson() => {
        'id': id,
        'destinationId': destinationId,
        'author': author,
        'country': country,
        'rating': rating,
        'text': text,
        'date': date.toIso8601String(),
        'helpful': helpful,
      };

  factory Review.fromJson(Map<String, dynamic> json) => Review(
        id: json['id'] as String,
        destinationId: json['destinationId'] as String,
        author: json['author'] as String,
        country: json['country'] as String? ?? '',
        rating: (json['rating'] as num).toDouble(),
        text: json['text'] as String,
        date: DateTime.parse(json['date'] as String),
        helpful: json['helpful'] as int? ?? 0,
      );
}
