import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie App',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
        ),
      ),
      home: const MovieHomePage(),
    );
  }
}

class MovieHomePage extends StatefulWidget {
  const MovieHomePage({super.key});

  @override
  State<MovieHomePage> createState() => _MovieHomePageState();
}

class _MovieHomePageState extends State<MovieHomePage> {
  int _selectedIndex = 0;

  final List<Map<String, String>> nowPlayingMovies = [
    {
      'title': 'Avengers: Endgame',
      'genre': 'Action/Sci-Fi',
      'year': '2019',
      'description': 'After Thanos wiped out half of all life in the universe, the remaining Avengers must do what is necessary to undo the Mad Titans deed.',
      'imageUrl': 'assets/images/avanger(1).jpg',
    },
    {
      'title': 'Avengers: Age of Ultron',
      'genre': 'Action/Adventure',
      'year': '2015',
      'description': 'When Tony Stark and Bruce Banner try to jump-start a dormant peacekeeping program called Ultron, things go horribly wrong.',
      'imageUrl': 'assets/images/avanger(2).jpg',
    },
  ];

  final List<Map<String, String>> trendingMovies = [
    {'title': 'Avengers: Infinity War', 'imageUrl': 'assets/images/avanger(3).jpg'},
    {'title': 'The Avengers', 'imageUrl': 'assets/images/avanger(4).jpg'},
    {'title': 'Avengers: Endgame', 'imageUrl': 'assets/images/avanger(1).jpg'},
  ];

  final List<Map<String, String>> popularMovies = [
    {'title': 'Avengers: Age of Ultron', 'imageUrl': 'assets/images/avanger(2).jpg'},
    {'title': 'Avengers: Infinity War', 'imageUrl': 'assets/images/avanger(3).jpg'},
    {'title': 'The Avengers', 'imageUrl': 'assets/images/avanger(4).jpg'},
  ];

  final List<Map<String, String>> topRatedMovies = [
    {'title': 'Avengers: Endgame', 'imageUrl': 'assets/images/avanger(1).jpg'},
    {'title': 'Avengers: Age of Ultron', 'imageUrl': 'assets/images/avanger(2).jpg'},
    {'title': 'Avengers: Infinity War', 'imageUrl': 'assets/images/avanger(3).jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildNowPlaying(),
            _buildSection('Trending', trendingMovies),
            _buildSection('Popular', popularMovies),
            _buildSection('Top Rated', topRatedMovies),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Genre',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
        ],
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.black,
      ),
    );
  }

  Widget _buildNowPlaying() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: Colors.black,
          padding: const EdgeInsets.all(16.0),
          child: const Text(
            'Now Playing',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        Container(
          height: 500.0,
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: PageView.builder(
            controller: PageController(viewportFraction: 0.85),
            itemCount: nowPlayingMovies.length,
            itemBuilder: (context, index) {
              final movie = nowPlayingMovies[index];
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          movie['imageUrl']!,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            print('Error loading image: ${movie['imageUrl']}');
                            print('Error: $error');
                            return Container(
                              color: Colors.grey,
                              child: Center(
                                child: Text(
                                  'Error loading image\nPath: ${movie['imageUrl']}',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.8),
                            ],
                          ),
                        ),
                      ),
                    Positioned(
                      bottom: 20,
                      left: 20,
                      right: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            movie['title']!,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '${movie['year']} - ${movie['genre']}',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            movie['description']!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              icon: const Icon(
                                Icons.play_circle_outline,
                                color: Colors.white,
                                size: 40,
                              ),
                              onPressed: () {
                                // Handle movie details navigation
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSection(String title, List<Map<String, String>> movies) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              TextButton(
                onPressed: () {
                  // Handle More button tap
                },
                child: const Text(
                  'More',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              return Container(
                width: 130,
                margin: const EdgeInsets.only(left: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    movies[index]['imageUrl']!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      print('Error loading image: ${movies[index]['imageUrl']}');
                      print('Error: $error');
                      return Container(
                        color: Colors.grey,
                        child: Center(
                          child: Text(
                            movies[index]['title']!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
