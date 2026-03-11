import 'package:flutter/material.dart';
import 'package:latihan_kuis_a/models/movie_model.dart';
import 'package:latihan_kuis_a/screen/movie_detail.dart';

class MovieListPage extends StatefulWidget {
  final String username;
  const MovieListPage({super.key, required this.username});
  

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  @override
  Widget build(BuildContext context) {
    
    /*
      implementasikan widget untuk menampilkan list movie yang sudah diambil dari dummy data
        - gunakan ListView.builder untuk menampilkan list movie
        - setiap item movie ditampilkan menggunakan Card widget yang berisi judul movie dan poster movie
        - ketika item movie ditekan, navigasikan ke halaman MovieDetailPage dengan membawa data movie yang dipilih
        
    
     */
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        title: Text('Welcome, ${widget.username}!'),
        titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      body: ListView.builder(
        itemCount: movieList.length,
        itemBuilder: (context, index) {
          final movie = movieList[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            elevation: 3,
            child: ListTile(
              title: Text('${movie.title} (${movie.year})'),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Genre: ${movie.genre}'),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 18),
                      SizedBox(width: 3),
                      Text("${movie.rating}/10"),
                    ],
                  ),
                ],
              ),
              leading: SizedBox(
                width: 56,
                height: 200,
                child: Image.network(movie.imgUrl, fit: BoxFit.cover),
              ),
              trailing: IconButton(
                icon: Icon(
                  movie.isSaved ? Icons.bookmark : Icons.bookmark_outline,
                  color: movie.isSaved ? Colors.blueAccent : null,
                ),
                onPressed: () {
                  setState(() {
                    movie.isSaved = !movie.isSaved;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(movie.isSaved
                          ? '"${movie.title}" ditambahkan ke Daftar'
                          : '"${movie.title}" dihapus dari Daftar'),
                          duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieDetail(movie: movie),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
