// To parse this JSON data, do
//
//     final movieRecommend = movieRecommendFromJson(jsonString);

import 'dart:convert';

MovieRecommend movieRecommendFromJson(String str) =>
    MovieRecommend.fromJson(json.decode(str));

String movieRecommendToJson(MovieRecommend data) =>
    json.encode(data.toJson());

class MovieRecommend {
  int page;
  List<Result> results;
  int totalPages;
  int totalResults;

  MovieRecommend({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory MovieRecommend.fromJson(Map<String, dynamic> json) => MovieRecommend(
        page: json["page"] ?? 1,
        results: List<Result>.from(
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
  bool adult;
  String backdropPath;
  int id;
  String title;
  String originalTitle;
  String overview;
  String posterPath;
  MediaType mediaType;
  OriginalLanguage originalLanguage;
  List<int> genreIds;
  double popularity;
  DateTime releaseDate;
  bool video;
  double voteAverage;
  int voteCount;

  Result({
    required this.adult,
    required this.backdropPath,
    required this.id,
    required this.title,
    required this.originalTitle,
    required this.overview,
    required this.posterPath,
    required this.mediaType,
    required this.originalLanguage,
    required this.genreIds,
    required this.popularity,
    required this.releaseDate,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        adult: json["adult"] ?? false,
        backdropPath: json["backdrop_path"] ?? "",
        id: json["id"] ?? 0,
        title: json["title"] ?? json["name"] ?? "Untitled",
        originalTitle:
            json["original_title"] ?? json["original_name"] ?? "Unknown",
        overview: json["overview"] ?? "",
        posterPath: json["poster_path"] ?? "",
        mediaType: mediaTypeValues.map[json["media_type"]] ?? MediaType.MOVIE,
        originalLanguage: originalLanguageValues
                .map[json["original_language"]] ??
            OriginalLanguage.EN,
        genreIds: List<int>.from(json["genre_ids"].map((x) => x)),
        popularity: (json["popularity"] ?? 0).toDouble(),
        releaseDate: DateTime.tryParse(json["release_date"] ?? "") ??
            DateTime(2000, 1, 1),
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
        "original_language": originalLanguageValues.reverse[originalLanguage],
        "genre_ids": List<dynamic>.from(genreIds.map((x) => x)),
        "popularity": popularity,
        "release_date": releaseDate.toIso8601String(),
        "video": video,
        "vote_average": voteAverage,
        "vote_count": voteCount,
      };
}

// ignore: constant_identifier_names
enum MediaType { MOVIE }

final mediaTypeValues = EnumValues({
  "movie": MediaType.MOVIE,
});

// ignore: constant_identifier_names
enum OriginalLanguage { EN, FR, HI }

final originalLanguageValues = EnumValues({
  "en": OriginalLanguage.EN,
  "fr": OriginalLanguage.FR,
  "hi": OriginalLanguage.HI,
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
