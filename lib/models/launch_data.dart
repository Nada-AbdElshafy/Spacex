class Launch {
  final String name;
  final String dateUtc;
  final String? details;
  final String image;

  Launch({
    required this.name,
    required this.dateUtc,
    this.details,
    required this.image,
  });

  factory Launch.fromJson(Map<String, dynamic> json) {
    final imageUrl = json['links']?['patch']?['large'];

    return Launch(
      name: json['name'] ?? 'Unknown Mission',
      dateUtc: json['date_utc'] ?? 'Unknown Date',
      details: json['details'],
      image: (imageUrl != null && imageUrl.toString().isNotEmpty)
          ? imageUrl
          : 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/de/SpaceX-Logo.svg/512px-SpaceX-Logo.svg.png',
    );
  }
}
