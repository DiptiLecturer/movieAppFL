
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/movie_provider.dart';
import '../widgets/movie_card.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();

    // Fetch movies when HomeScreen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieProvider>().fetchMovies();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFF101014),

      appBar: AppBar(

        backgroundColor: const Color(0xFF101014),

        title: const Text(
          "Movie Explorer",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(
              Icons.movie_filter,
              color: Colors.redAccent,
              size: 28,
            ),
          ),
        ],
      ),

      body: Consumer<MovieProvider>(
        builder: (context, provider, child) {

          return Column(
            children: [

              // Search Field
              Padding(
                padding: const EdgeInsets.all(16),

                child: TextField(

                  onChanged: (value) {
                    provider.searchMovies(value);
                  },

                  style: const TextStyle(
                    color: Colors.white,
                  ),

                  decoration: InputDecoration(

                    hintText: "Search movies...",

                    hintStyle: const TextStyle(
                      color: Colors.white54,
                    ),

                    prefixIcon: const Icon(
                      Icons.search,
                      color: Colors.white54,
                    ),

                    filled: true,
                    fillColor: const Color(0xFF1C1C24),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),

                  ),
                ),
              ),

              // Sorting Section
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),

                child: Row(
                  children: [

                    const Text(
                      "Popular Movies",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Spacer(),

                    const Icon(
                      Icons.sort,
                      color: Colors.white70,
                    ),

                    const SizedBox(width: 8),

                    DropdownButton<String>(

                      value: provider.sortBy,

                      dropdownColor: const Color(0xFF252530),

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                      ),

                      underline: const SizedBox(),

                      items: [
                        'Popularity',
                        'Rating',
                        'Title',
                        'Release Date',
                      ].map((value) {

                        return DropdownMenuItem(
                          value: value,
                          child: Text(value),
                        );

                      }).toList(),

                      onChanged: (value) {

                        if (value != null) {
                          provider.changeSorting(value);
                        }

                      },
                    ),

                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Movie List
              Expanded(

                child: Builder(
                  builder: (context) {

                    // Loading State
                    if (provider.isLoading) {

                      return const Center(
                        child: CircularProgressIndicator(
                          color: Colors.redAccent,
                        ),
                      );
                    }

                    // Error State
                    if (provider.errorMessage.isNotEmpty) {

                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            const Icon(
                              Icons.error_outline,
                              color: Colors.redAccent,
                              size: 50,
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              "Something went wrong!",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              provider.errorMessage,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white54,
                              ),
                            ),

                            const SizedBox(height: 15),

                            ElevatedButton(
                              onPressed: () {
                                provider.fetchMovies();
                              },
                              child: const Text("Try Again"),
                            ),

                          ],
                        ),
                      );
                    }

                    final movies = provider.filteredMovies;

                    // Empty State
                    if (movies.isEmpty) {

                      return const Center(
                        child: Text(
                          "No movies found!",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 18,
                          ),
                        ),
                      );
                    }

                    // Movie Grid
                    return RefreshIndicator(

                      color: Colors.redAccent,

                      onRefresh: () {
                        return provider.fetchMovies();
                      },

                      child: GridView.builder(

                        padding: const EdgeInsets.all(16),

                        physics: const AlwaysScrollableScrollPhysics(),

                        itemCount: movies.length,

                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(

                          crossAxisCount: 2,

                          crossAxisSpacing: 14,

                          mainAxisSpacing: 14,

                          childAspectRatio: 0.57,
                        ),

                        itemBuilder: (context, index) {

                          final movie = movies[index];

                          return MovieCard(
                            movie: movie,
                          );

                        },
                      ),
                    );
                  },
                ),
              ),

            ],
          );
        },
      ),
    );
  }
}
