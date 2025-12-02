import 'dart:convert';

Trending trendingFromJson(String str) => Trending.fromJson(json.decode(str));

String trendingToJson(Trending data) => json.encode(data.toJson());

class Trending {
  final int page;
  final List<Result> results;
  final int totalPages;
  final int totalResults;

  Trending({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory Trending.fromJson(Map<String, dynamic> json) => Trending(
        page: json["page"] ?? 1,
        results: json["results"] == null
            ? []
            : List<Result>.from(
                json["results"].map((x) => Result.fromJson(x))),
        totalPages: json["total_pages"] ?? 1,
        totalResults: json["total_results"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "page": page,
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
        "total_pages": totalPages,
        "total_results": totalResults,
      };
}

class Result {
  final bool adult;
  final String? backdropPath;
  final int id;
  final String? title;
  final String? originalTitle;
  final String? overview;
  final String? posterPath;
  final MediaType? mediaType;
  final String? originalLanguage;
  final List<int> genreIds;
  final double popularity;
  final DateTime? releaseDate;
  final bool video;
  final double voteAverage;
  final int voteCount;

  Result({
    required this.adult,
    this.backdropPath,
    required this.id,
    this.title,
    this.originalTitle,
    this.overview,
    this.posterPath,
    this.mediaType,
    this.originalLanguage,
    required this.genreIds,
    required this.popularity,
    this.releaseDate,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        adult: json["adult"] ?? false,
        backdropPath: json["backdrop_path"],
        id: json["id"] ?? 0,
        // Handles both movie and TV show naming
        title: json["title"] ?? json["name"] ?? "Unknown",
        originalTitle:
            json["original_title"] ?? json["original_name"] ?? "Unknown",
        overview: json["overview"] ?? "",
        posterPath: json["poster_path"],
        mediaType: mediaTypeValues.map[json["media_type"]],
        originalLanguage: json["original_language"],
        genreIds: json["genre_ids"] == null
            ? []
            : List<int>.from(json["genre_ids"].map((x) => x)),
        popularity: (json["popularity"] ?? 0).toDouble(),
        releaseDate: json["release_date"] == null || json["release_date"] == ""
            ? null
            : DateTime.tryParse(json["release_date"]),
        video: json["video"] ?? false,
        voteAverage: (json["vote_average"] ?? 0).toDouble(),
        voteCount: json["vote_count"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "adult": adult,
        "backdrop_path": backdropPath,
        "id": id,
        "title": title,
        "original_title": originalTitle,
        "overview": overview,
        "poster_path": posterPath,
        "media_type": mediaTypeValues.reverse[mediaType],
        "original_language": originalLanguage,
        "genre_ids": List<dynamic>.from(genreIds.map((x) => x)),
        "popularity": popularity,
        "release_date": releaseDate?.toIso8601String(),
        "video": video,
        "vote_average": voteAverage,
        "vote_count": voteCount,
      };
}

// ignore: constant_identifier_names
enum MediaType { MOVIE, TV, PERSON }

final mediaTypeValues = EnumValues({
  "movie": MediaType.MOVIE,
  "tv": MediaType.TV,
  "person": MediaType.PERSON,
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
