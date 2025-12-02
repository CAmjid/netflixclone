import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:netflixclone/common/utilis.dart';
import 'package:netflixclone/model/movie_details.dart';
import 'package:netflixclone/model/recommend.dart';
import 'package:netflixclone/model/vedios.dart';
import 'package:netflixclone/service/api_service.dart';
import 'package:url_launcher/url_launcher.dart'; 

class MovieDetailedScreen extends StatefulWidget {
  final int movieId;
  const MovieDetailedScreen({super.key, required this.movieId});

  @override
  State<MovieDetailedScreen> createState() => _MovieDetailedScreenState();
}

class _MovieDetailedScreenState extends State<MovieDetailedScreen> {
  final ApiService apiService = ApiService();
  late Future<MovieDetails?> detailsData;
  late Future<MovieRecommend?> recommendData;
  late Future<Vedios?> videoData;
  String? youtubeKey;

  @override
  void initState() {
    super.initState();
    getMovieDetails();
  }

  void getMovieDetails() async {
    
    detailsData =  apiService.detailsMovie(widget.movieId);
    recommendData =  apiService.recommendMovie(widget.movieId);
    videoData = apiService.movieVedio(widget.movieId); 

    final videos = await videoData;
    // ignore: avoid_print
    print("🎬 Videos fetched: ${videos?.results.length}");

    if (videos != null && videos.results.isNotEmpty) {
      
      final trailer = videos.results.firstWhere(
        (video) =>
            video.site.toLowerCase() == "youtube" &&
            (video.type.toLowerCase() == "trailer" ||
             video.type.toLowerCase() == "teaser" ||
             video.type.toLowerCase() == "clip"),
        orElse: () => videos.results.first,
      );

      // ignore: avoid_print
      print("✅ YouTube key found: ${trailer.key}");

      setState(() {
        youtubeKey = trailer.key;
      });
    } else {
      // ignore: avoid_print
      print("⚠️ No videos found for this movie.");
    }
  }

  void playTrailer() async {
    if (youtubeKey != null && youtubeKey!.isNotEmpty) {
      final Uri url = Uri.parse("https://www.youtube.com/watch?v=$youtubeKey");
      
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Could not open trailer")),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Trailer not available")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Size screen = MediaQuery.of(context).size;

    String formatRuntime(int runtime) {
      int hours = runtime ~/ 60;
      int minutes = runtime % 60;
      return '${hours}h ${minutes}m';
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: FutureBuilder(
          future: detailsData,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              final details = snapshot.data;
              return Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        height: screen.height * 0.45,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: CachedNetworkImageProvider(
                              '$imageurl${details!.posterPath}',
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 30,
                        right: 10,
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.black54,
                              child: GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: const Icon(Icons.close, color: Colors.white),
                              ),
                            ),
                            const SizedBox(width: 10),
                            const CircleAvatar(
                              backgroundColor: Colors.black54,
                              child: Icon(Icons.cast, color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                      
                      Positioned(
                        top: 130,
                        left: screen.width * 0.4,
                        child: GestureDetector(
                          onTap: playTrailer,
                          child: const Icon(
                            Icons.play_circle_outline,
                            color: Colors.white,
                            size: 80,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          details.title!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              details.releaseDate!.year.toString(),
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              formatRuntime(details.runtime!),
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'HD',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: playTrailer,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.play_arrow, color: Colors.black),
                              SizedBox(width: 5),
                              Text(
                                'Play Trailer',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.shade700,
                          ),
                          onPressed: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.download, color: Colors.white),
                              SizedBox(width: 5),
                              Text(
                                'Download',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          details.overview.toString(),
                          maxLines: 5,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  FutureBuilder(
                    future: recommendData,
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        final movie = snapshot.data;
                        return movie!.results.isEmpty
                            ? const SizedBox()
                            : Column(
                                children: [
                                  const Text(
                                    'See More',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 20),
                                  SizedBox(
                                    height: 200,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: movie.results.length,
                                      itemBuilder: (context, index) {
                                        return CachedNetworkImage(
                                          imageUrl:
                                              '$imageurl${movie.results[index].posterPath}',
                                          height: 200,
                                          width: 150,
                                          fit: BoxFit.cover,
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              );
                      }
                      return const SizedBox();
                    },
                  ),
                ],
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
