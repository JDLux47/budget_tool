class UserProfile {
  final int? id;
  final String name;
  final String theme;   // 'light'/'dark'
  final String language; // 'ru', 'en'
  final String currency; // валюта (RUB, USD)

  UserProfile({
    this.id,
    required this.name,
    required this.theme,
    required this.language,
    required this.currency,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'theme': theme,
    'language': language,
    'currency': currency,
  };

  static UserProfile fromMap(Map<String, dynamic> map) => UserProfile(
    id: map['id'] as int?,
    name: map['name'] as String,
    theme: map['theme'] as String,
    language: map['language'] as String,
    currency: map['currency'] as String,
  );
}
