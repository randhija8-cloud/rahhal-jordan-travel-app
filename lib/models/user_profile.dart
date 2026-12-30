class UserProfile {
  const UserProfile({
    required this.name,
    this.email = '',
    this.country = '',
    this.avatarIndex = 0,
    this.signedIn = false,
  });

  /// Default profile used before the user signs in.
  static const guest = UserProfile(name: 'Rahhal traveler');

  final String name;
  final String email;
  final String country;
  final int avatarIndex;
  final bool signedIn;

  UserProfile copyWith({
    String? name,
    String? email,
    String? country,
    int? avatarIndex,
    bool? signedIn,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      country: country ?? this.country,
      avatarIndex: avatarIndex ?? this.avatarIndex,
      signedIn: signedIn ?? this.signedIn,
    );
  }

  Map<String, Object> toJson() => {
        'name': name,
        'email': email,
        'country': country,
        'avatarIndex': avatarIndex,
        'signedIn': signedIn,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        name: json['name'] as String? ?? guest.name,
        email: json['email'] as String? ?? '',
        country: json['country'] as String? ?? '',
        avatarIndex: json['avatarIndex'] as int? ?? 0,
        signedIn: json['signedIn'] as bool? ?? false,
      );
}
