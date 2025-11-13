class Character {
  final int id;
  final String name;
  final String gender;
  final String occupation;
  final String status;
  final String image;
  final List<String> phrases;

  Character({
    required this.id,
    required this.name,
    required this.gender,
    required this.occupation,
    required this.status,
    required this.image,
    required this.phrases,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      gender: json['gender'] ?? '',
      occupation: json['occupation'] ?? '',
      status: json['status'] ?? '',
      image: 'https://thesimpsonsapi.com${json['portrait_path'] ?? ''}',
      phrases: (json['phrases'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }
}
