// ignore_for_file: avoid_print

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:netflixclone/common/utilis.dart';
import 'package:netflixclone/model/movie_details.dart';
import 'package:netflixclone/model/recommend.dart';
import 'package:netflixclone/model/search_movies.dart';
import 'package:netflixclone/model/top_rated_movies_model.dart';
import 'package:netflixclone/model/trending_model.dart';
import 'package:netflixclone/model/tv_popular.dart';
// import 'package:netflixclone/model/movie_model.dart';
import 'package:netflixclone/model/upcoming_move_model.dart';
import 'package:netflixclone/model/vedios.dart';


class ApiService {
  Future<Upcoming?> getData() async {
    try {
      const endpoint = "movie/upcoming";
      final apiUrl = "$baseurl$endpoint?api_key=$apikey";

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Upcoming.fromJson(data);
      } else {
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching movies: $e');
      return null;
    }
  }

  Future<Upcoming?> trending() async {
    try {
      const endpoint = "movie/upcoming";
      final apiUrl = "$baseurl$endpoint?api_key=$apikey";

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Upcoming.fromJson(data);
      } else {
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching movies: $e');
      return null;
    }
  }

  Future<Trending?> trendingMovies() async {
    try {
      const endpoint = "trending/movie/day";
      final apiUrl = "$baseurl$endpoint?api_key=$apikey";

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Trending.fromJson(data);
      } else {
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching trending movies: $e');
      return null;
    }
  }

  Future<Toprated?> topratedMovies() async {
    try {
      const endpoint = "movie/top_rated";
      final apiUrl = "$baseurl$endpoint?api_key=$apikey";

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Toprated.fromJson(data);
      } else {
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching movies: $e');
      return null;
    }
  }

  Future<Tvpopular?> tvpopularSeries() async {
    try {
      const endpoint = "tv/popular";

      final apiUrl = "$baseurl$endpoint?api_key=$apikey";

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Tvpopular.fromJson(data);
      } else {
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching movies: $e');
      return null;
    }
  }

  Future<MovieDetails?> detailsMovie(int movieId) async {
    try {
      final endpoint = "movie/$movieId";

      final apiUrl = "$baseurl$endpoint?api_key=$apikey";

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return MovieDetails.fromJson(data);
      } else {
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching movies: $e');
      return null;
    }
  }

  Future<MovieRecommend?> recommendMovie(int movieId) async {
    try {
      final endpoint = "movie/$movieId/recommendation";

      final apiUrl = "$baseurl$endpoint?api_key=$apikey";

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return MovieRecommend.fromJson(data);
      } else {
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching movies: $e');
      return null;
    }
  }

  Future<SearchMovie?> movieSearch(String query) async {
    try {
      final endpoint = "search/movie?query=$query";

      final apiUrl = "$baseurl$endpoint";

      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Authorization':
              ' Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIwOWUwZjQ4OWY0MzBkMTAyZTRjOGI1MTYyNjdjMjFkYyIsIm5iZiI6MTc1OTgyNzI3MC41NTQsInN1YiI6IjY4ZTRkNTQ2YTZkNTkyODZhZWJkOWY5YSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.IOxky9XFTTwe0DWvWJoF4fRWuL3cESZkHHLeOsFY40c',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return SearchMovie.fromJson(data);
      } else {
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching movies: $e');
      return null;
    }
  }


  Future<Vedios?> movieVedio(int movieId) async {
    try {
      final endpoint = "movie/$movieId/vedios";

      final apiUrl = "$baseurl$endpoint?api_key=$apikey";

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Vedios.fromJson(data);
      } else {
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching movies: $e');
      return null;
    }
  }
}
