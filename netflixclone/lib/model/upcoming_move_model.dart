// To parse this JSON data, do
//
//     final upcoming = upcomingFromJson(jsonString);

import 'dart:convert';

Upcoming upcomingFromJson(String str) => Upcoming.fromJson(json.decode(str));

String upcomingToJson(Upcoming data) => json.encode(data.toJson());

class Upcoming {
  final Dates? dates;
  final int? page;
  final List<Result>? results;
  final int? totalPages;
  final int? totalResults;

  Upcoming({
    this.dates,
    this.page,
    this.results,
    this.totalPages,
    this.totalResults,
  });

  factory Upcoming.fromJson(Map<String, dynamic> json) => Upcoming(
        dates: json["dates"] != null ? Dates.fromJson(json["dates"]) : null,
        page: json["page"] ?? 1,
        results: json["results"] == null
            ? []
            : List<Result>.from(
                json["results"].map((x) => Result.fromJson(x))),
        totalPages: json["total_pages"] ?? 1,
        totalResults: json["total_results"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "dates": dates?.toJson(),
        "page": page,
        "results":
            results == null ? [] : List<dynamic>.from(results!.map((x) => x.toJson())),
        "total_pages": totalPages,
        "total_results": totalResults,
      };
}

class Dates {
  final DateTime? maximum;
  final DateTime? minimum;

  Dates({
    this.maximum,
    this.minimum,
  });

  factory Dates.fromJson(Map<String, dynamic> json) => Dates(
        maximum: json["maximum"] == null
            ? null
            : DateTime.tryParse(json["maximum"]),
        minimum: json["minimum"] == null
            ? null
            : DateTime.tryParse(json["minimum"]),
      );

  Map<String, dynamic> toJson() => {
        "maximum": maximum?.toIso8601String(),
        "minimum": minimum?.toIso8601String(),
      };
}

class Result {
  final bool? adult;
  final String? backdropPath;
  final List<int>? genreIds;
  final int? id;
  final OriginalLanguage? originalLanguage;
  final String? originalTitle;
  final String? overview;
  final double? popularity;
  final String? posterPath;
  final DateTime? releaseDate;
  final String? title;
  final bool? video;
  final double? voteAverage;
  final int? voteCount;

  Result({
    this.adult,
    this.backdropPath,
    this.genreIds,
    this.id,
    this.originalLanguage,
    this.originalTitle,
    this.overview,
    this.popularity,
    this.posterPath,
    this.releaseDate,
    this.title,
    this.video,
    this.voteAverage,
    this.voteCount,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        adult: json["adult"] ?? false,
        backdropPath: json["backdrop_path"],
        genreIds: json["genre_ids"] == null
            ? []
            : List<int>.from(json["genre_ids"].map((x) => x)),
        id: json["id"] ?? 0,
        originalLanguage:
            originalLanguageValues.map[json["original_language"]],
        originalTitle: json["original_title"] ?? "Unknown",
        overview: json["overview"] ?? "",
        popularity: (json["popularity"] ?? 0).toDouble(),
        posterPath: json["poster_path"],
        releaseDate: json["release_date"] == null || json["release_date"] == ""
            ? null
            : DateTime.tryParse(json["release_date"]),
        title: json["title"] ?? "Untitled",
        video: json["video"] ?? false,
        voteAverage: (json["vote_average"] ?? 0).toDouble(),
        voteCount: json["vote_count"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "adult": adult,
        "backdrop_path": backdropPath,
        "genre_ids": genreIds == null
            ? []
            : List<dynamic>.from(genreIds!.map((x) => x)),
        "id": id,
        "original_language":
            originalLanguageValues.reverse[originalLanguage],
        "original_title": originalTitle,
        "overview": overview,
        "popularity": popularity,
        "poster_path": posterPath,
        "release_date": releaseDate?.toIso8601String(),
        "title": title,
        "video": video,
        "vote_average": voteAverage,
        "vote_count": voteCount,
      };
}

// ignore: constant_identifier_names
enum OriginalLanguage { EN, FR, ZH }

final originalLanguageValues = EnumValues({
  "en": OriginalLanguage.EN,
  "fr": OriginalLanguage.FR,
  "zh": OriginalLanguage.ZH,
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
