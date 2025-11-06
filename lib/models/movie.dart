class Movie {
  final String id;
  final String title;
  final String imageUrl;
  final double rating;
  final int year;
  final String type;
  final String duration;
  final String director;
  final String plotSummary;
  final List<String> genres;
  final List<CastMember> cast;

  Movie({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.rating,
    required this.year,
    required this.type,
    required this.duration,
    required this.director,
    required this.plotSummary,
    required this.genres,
    required this.cast,
  });
}

class CastMember {
  final String name;
  final String imageUrl;

  CastMember({required this.name, required this.imageUrl});
}

class DayOption {
  final String day;
  final int date;
  final bool isSelected;

  DayOption({required this.day, required this.date, this.isSelected = false});
}
