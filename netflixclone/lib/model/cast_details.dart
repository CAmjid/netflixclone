// To parse this JSON data, do
//
//     final castDetails = castDetailsFromJson(jsonString);

import 'dart:convert';

CastDetails castDetailsFromJson(String str) => CastDetails.fromJson(json.decode(str));

String castDetailsToJson(CastDetails data) => json.encode(data.toJson());

class CastDetails {
    List<dynamic> cast;
    List<Crew> crew;
    int id;

    CastDetails({
        required this.cast,
        required this.crew,
        required this.id,
    });

    factory CastDetails.fromJson(Map<String, dynamic> json) => CastDetails(
        cast: List<dynamic>.from(json["cast"].map((x) => x)),
        crew: List<Crew>.from(json["crew"].map((x) => Crew.fromJson(x))),
        id: json["id"],
    );

    Map<String, dynamic> toJson() => {
        "cast": List<dynamic>.from(cast.map((x) => x)),
        "crew": List<dynamic>.from(crew.map((x) => x.toJson())),
        "id": id,
    };
}

class Crew {
    bool adult;
    String backdropPath;
    List<int> genreIds;
    int id;
    OriginalLanguage originalLanguage;
    String originalTitle;
    String overview;
    double popularity;
    String posterPath;
    DateTime releaseDate;
    String title;
    bool video;
    double voteAverage;
    int voteCount;
    String creditId;
    Department department;
    String job;

    Crew({
        required this.adult,
        required this.backdropPath,
        required this.genreIds,
        required this.id,
        required this.originalLanguage,
        required this.originalTitle,
        required this.overview,
        required this.popularity,
        required this.posterPath,
        required this.releaseDate,
        required this.title,
        required this.video,
        required this.voteAverage,
        required this.voteCount,
        required this.creditId,
        required this.department,
        required this.job,
    });

    factory Crew.fromJson(Map<String, dynamic> json) => Crew(
        adult: json["adult"],
        backdropPath: json["backdrop_path"],
        genreIds: List<int>.from(json["genre_ids"].map((x) => x)),
        id: json["id"],
        originalLanguage: originalLanguageValues.map[json["original_language"]]!,
        originalTitle: json["original_title"],
        overview: json["overview"],
        popularity: json["popularity"]?.toDouble(),
        posterPath: json["poster_path"],
        releaseDate: DateTime.parse(json["release_date"]),
        title: json["title"],
        video: json["video"],
        voteAverage: json["vote_average"]?.toDouble(),
        voteCount: json["vote_count"],
        creditId: json["credit_id"],
        department: departmentValues.map[json["department"]]!,
        job: json["job"],
    );

    Map<String, dynamic> toJson() => {
        "adult": adult,
        "backdrop_path": backdropPath,
        "genre_ids": List<dynamic>.from(genreIds.map((x) => x)),
        "id": id,
        "original_language": originalLanguageValues.reverse[originalLanguage],
        "original_title": originalTitle,
        "overview": overview,
        "popularity": popularity,
        "poster_path": posterPath,
        "release_date": "${releaseDate.year.toString().padLeft(4, '0')}-${releaseDate.month.toString().padLeft(2, '0')}-${releaseDate.day.toString().padLeft(2, '0')}",
        "title": title,
        "video": video,
        "vote_average": voteAverage,
        "vote_count": voteCount,
        "credit_id": creditId,
        "department": departmentValues.reverse[department],
        "job": job,
    };
}

enum Department {
    // ignore: constant_identifier_names
    ART
}

final departmentValues = EnumValues({
    "Art": Department.ART
});

enum OriginalLanguage {
    // ignore: constant_identifier_names
    EN
}

final originalLanguageValues = EnumValues({
    "en": OriginalLanguage.EN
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
