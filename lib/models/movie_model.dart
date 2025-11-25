class Movie {
  final String id;
  final String title;
  final String image;
  final String releaseDate;
  final String rating;
  final List<String> genres;
  final String description;
  final String director;
  final String duration;

  Movie({
    required this.id,
    required this.title,
    required this.image,
    required this.releaseDate,
    required this.rating,
    required this.genres,
    required this.description,
    required this.director,
    required this.duration,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      image: json['imgUrl']?.toString() ?? '',
      releaseDate: json['release_date']?.toString() ?? '',
      rating: json['rating']?.toString() ?? '',
      genres: List<String>.from(json['genre'] ?? []),
      description: json['description']?.toString() ?? '',
      director: json['director']?.toString() ?? '',
      duration: json['duration']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'imgUrl': image,
      'release_date': releaseDate,
      'rating': rating,
      'genre': genres,
      'description': description,
      'director': director,
      'duration': duration,
    };
  }
}
