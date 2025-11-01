import 'package:flutter/material.dart';
import '../models/news_model.dart';
import 'package:intl/intl.dart';

class DetailScreen extends StatelessWidget {
  final Article article;
  const DetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    // Format Tanggal
    final publishedDate = DateFormat('dd MMMM yyyy HH:mm').format(
      DateTime.parse(article.publishedAt).toLocal(),
    );

    return Scaffold(
      // Latar belakang hitam
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text('Detail Berita'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ), // AppBar
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Gambar Berita
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                article.urlToImage,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                // Error builder
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 200,
                  color: Colors.grey[900], // Latar error gelap
                  child: Center(child: Icon(Icons.image_not_supported, color: Colors.grey[700])),
                ), // Container
              ), // Image.network
            ), // ClipRRect
            const SizedBox(height: 16.0),

            // Judul
            Text(
              article.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ), // TextStyle
            ), // Text
            const SizedBox(height: 8.0),

            // Tanggal Publikasi
            Text(
              'Dipublikasikan: $publishedDate',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ), // TextStyle
            ), // Text

            // Divider
            Divider(height: 30, color: Colors.grey[800]),

            // Deskripsi/Konten
            Text(
              article.description,
              style: TextStyle(fontSize: 16, color: Colors.grey[300], height: 1.5),
            ), // Text
            const SizedBox(height: 20.0),
            Text(
              article.content,
              style: TextStyle(fontSize: 16, color: Colors.grey[300], height: 1.5),
            ), // Text
            const SizedBox(height: 20.0),

            // Tautan Sumber
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  // Untuk membuka sumber berita asli di browser
                  SnackBar(
                    content: Text('Membuka sumber: ${article.url}'),
                    backgroundColor: Colors.blueAccent,
                  ), // SnackBar
                );
              },
              icon: const Icon(Icons.link),
              label: const Text('Baca Sumber Asli'),
            ), // ElevatedButton.icon
          ], // <Widget>[]
        ), // Column
      ), // SingleChildScrollView
    ); // Scaffold
  }
}