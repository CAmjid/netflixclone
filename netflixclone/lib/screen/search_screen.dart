import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:netflixclone/common/utilis.dart';
import 'package:netflixclone/model/search_movies.dart';
import 'package:netflixclone/screen/movie_detailed_screen.dart';
import 'package:netflixclone/service/api_service.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  ApiService apiService = ApiService();
  final moviecontroller = TextEditingController();
  SearchMovie? searchmovie;
  void search(String query) {
    apiService.movieSearch(query).then((result) {
      setState(() {
        searchmovie = result;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CupertinoTextField(
              controller: moviecontroller,
              padding: EdgeInsets.all(10),
              suffix: Icon(CupertinoIcons.search, color: Colors.grey),
              prefix: Icon(Icons.cancel, color: Colors.white),
              style: TextStyle(
                color: Colors.white,
                backgroundColor: Colors.grey.shade300,
              ),
              onChanged: (value) {
                if (value.isEmpty) {
                } else {
                  search(moviecontroller.text);
                }
              },
            ),
            moviecontroller.text.isEmpty
                ? SizedBox()
                : searchmovie == null
                ? SizedBox.shrink()
                : ListView.builder(
                    itemCount: searchmovie?.results.length,
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final search = searchmovie!.results[index];
                      return search.backdropPath == null
                          ? SizedBox()
                          : Stack(
                              children: [
                                Padding(
                                  padding: EdgeInsets.all(10),
                                  child: InkWell(
                                    onTap: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=>MovieDetailedScreen(movieId:index)));
                                    },
                                    child: Container(
                                      height: 90,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Row(
                                        children: [
                                          CachedNetworkImage(
                                            imageUrl:
                                                '$imageurl${search.backdropPath},',
                                            fit: BoxFit.contain,
                                            width: 150,
                                          ),
                                          SizedBox(width: 20),
                                          Flexible(
                                            
                                            child: Text(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              search.title,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 50,
                                  top: 55,
                                  bottom: 50,
                                  child: Icon(
                                    Icons.play_circle,
                                    color: Colors.white,
                                    size: 25,
                                  ),
                                ),
                              ],
                            );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
