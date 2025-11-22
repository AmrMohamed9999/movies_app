class Movie {
  final int id;
  final String title;
  final String summary;
  final String poster;
  final double rating;

  Movie({
    required this.id,
    required this.title,
    required this.summary,
    required this.poster,
    required this.rating,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      summary: json['summary'] ?? '',
      poster: json['medium_cover_image'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
    );
  }
}
