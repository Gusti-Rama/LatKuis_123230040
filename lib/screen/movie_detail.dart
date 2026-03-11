import 'package:flutter/material.dart';
// 1. CRITICAL: Import your model so Flutter knows what a "Movie" is
import 'package:latihan_kuis_a/models/movie_model.dart';

class MovieDetail extends StatefulWidget {
  final MovieModel movie;

  const MovieDetail({super.key, required this.movie});

  @override
  State<MovieDetail> createState() => _MovieDetailState();
}

class _MovieDetailState extends State<MovieDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Movie Details'),
        titleTextStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    widget.movie.imgUrl,
                    fit: BoxFit.cover,
                    // width:
                    //     MediaQuery.of(context).size.width *
                    //     0.8, // Responsive width
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Text(
                '${widget.movie.title} (${widget.movie.year})',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                'Directed by ${widget.movie.director}',
                style: const TextStyle(fontSize: 20),
              ),

              const SizedBox(height: 5),

              Text(widget.movie.synopsis, style: const TextStyle(fontSize: 18)),

              const SizedBox(height: 20),

              Text(
                'Genre: ${widget.movie.genre}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                'Casts: ${widget.movie.casts.join(', ')}',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 28),
                  const SizedBox(width: 4),
                  Text(
                    "Rated ${widget.movie.rating}/10",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              // const Divider(height: 40),
              const SizedBox(height: 10),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  child: const Text('Go to Wikipedia'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
