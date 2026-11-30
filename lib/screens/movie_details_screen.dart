
import 'package:flutter/material.dart';
import '../models/movie_model.dart';

class MovieDetailsScreen extends StatelessWidget {

  final Movie movie;

  const MovieDetailsScreen({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {

    final posterUrl =
        "https://image.tmdb.org/t/p/w500${movie.posterPath}";

    final backdropUrl =
        "https://image.tmdb.org/t/p/w780${movie.backdropPath}";

    return Scaffold(

      backgroundColor: const Color(0xFF101014),

      body: CustomScrollView(
        slivers: [

          // App Bar with Movie Poster
          SliverAppBar(

            expandedHeight: 350,

            pinned: true,

            backgroundColor: const Color(0xFF101014),

            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.arrow_back,
                color: Colors.white,
              ),
            ),

            flexibleSpace: FlexibleSpaceBar(

              background: Stack(
                fit: StackFit.expand,
                children: [

                  movie.posterPath.isNotEmpty
                      ? Image.network(
                    backdropUrl,
                    fit: BoxFit.cover,
                  )
                      : Container(
                    color: Colors.black26,
                    child: const Icon(Icons.movie, size: 80),
                  ),

                  // Dark Gradient
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Color(0xFF101014),
                        ],
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),

          // Movie Details
          SliverToBoxAdapter(

            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Movie Title
                  Text(
                    movie.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Rating and Release Date
                  Row(
                    children: [

                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        movie.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(width: 20),

                      const Icon(
                        Icons.calendar_month,
                        color: Colors.white54,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        movie.releaseDate.isNotEmpty
                            ? movie.releaseDate
                            : "Unknown",
                        style: const TextStyle(
                          color: Colors.white70,
                        ),
                      ),

                    ],
                  ),

                  const SizedBox(height: 25),

                  // Overview
                  const Text(
                    "Overview",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    movie.overview.isNotEmpty
                        ? movie.overview
                        : "No description available.",
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.7,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Popularity
                  const Text(
                    "Popularity",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    movie.popularity.toStringAsFixed(1),
                    style: const TextStyle(
                      color: Colors.redAccent,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 40),

                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}
