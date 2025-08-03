class Rocket {
  final String id;
  final String name;
  final String image;
  final double height;
  final double mass;
  final String firstFlight;

  Rocket({
    required this.id,
    required this.name,
    required this.image,
    required this.height,
    required this.mass,
    required this.firstFlight,
  });

  factory Rocket.fromJson(Map<String, dynamic> json) {
    final images = json['flickr_images'] as List<dynamic>;
    final image = images.isNotEmpty
        ? images[0] as String
        : 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/de/SpaceX-Logo.svg/512px-SpaceX-Logo.svg.png';

    return Rocket(
      id: json['id'],
      name: json['name'] ?? 'Unknown Rocket',
      image: image,
      height: (json['height']['meters'] ?? 0).toDouble(),
      mass: (json['mass']['kg'] ?? 0).toDouble(),
      firstFlight: json['first_flight'] ?? 'Unknown',
    );
  }
}
