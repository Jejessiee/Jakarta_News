import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/news_model.dart';
import '../models/weather_model.dart';
import '../service/api_service.dart';
import 'detail_screen.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Variabel untuk menampung 'Future' dari API
  late Future<ForecastResponse> _weatherFuture;
  late Future<List<Article>> _newsFuture;

  @override
  void initState() {
    super.initState();
    _fetchData(); // Memulai pengambilan data saat layar dimuat
  }

  // Fungsi untuk mengambil atau refresh data
  void _fetchData() {
    setState(() {
      // Memanggil metode static dari ApiService
      _weatherFuture = ApiService.fetchWeather();
      _newsFuture = ApiService.fetchTopHeadlines();
    });
  }

  // Widget cuaca per jam untuk menerima satu object WeatherForecast
  Widget _buildHourlyForecast(WeatherForecast forecast) {
    final time = DateTime.fromMillisecondsSinceEpoch(forecast.dt * 1000).toLocal();
    final hourFormat = DateFormat('HH:mm');

    return Container(
      width: 70,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F), // Abu-abu gelap (Card)
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[850]!),
      ), // BoxDecoration
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            hourFormat.format(time),
            style: const TextStyle(fontSize: 14, color: Color(0xFFBDBDBD)), // Abu-abu terang
          ), // Text
          Image.network(
            'https://openweathermap.org/img/wn/${forecast.icon}@2x.png',
            height: 40,
            width: 40,
          ), // Image.network
          Text(
            '${forecast.temp.round()}°C',
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ), // Text
        ],
      ), // Column
    ); // Container
  }

  // Widget dasar untuk menampung seluruh Card Berita
  Widget _buildNewsCard(Article article, {bool isLarge = false}) {
    return GestureDetector(
      onTap: () {
        // Untuk memillih berita
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailScreen(article: article)),
        );
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 4,
        color: const Color(0xFF1F1F1F), // Abu-abu gelap (Card)
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: isLarge ? _buildLargeCard(article) : _buildSmallCard(article),
      ), // Card
    ); // GestureDetector
  }

  // Card dengan gambar berita kecil dalam Row
  Widget _buildSmallCard(Article article) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.network(
              article.urlToImage,
              width: 100,
              height: 70,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 100,
                height: 70,
                color: Colors.grey.shade800,
                child: const Center(child: Icon(Icons.image_not_supported, size: 30, color: Color(0xFFBDBDBD))),
              ), // Container
            ), // Image.network
          ), // ClipRRect
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ), // Text
                Text(
                  DateFormat('dd MMM').format(DateTime.parse(article.publishedAt)),
                  style: const TextStyle(color: Color(0xFFBDBDBD), fontSize: 12),
                ), // Text
              ],
            ), // Column
          ), // Expanded
        ], // children
      ), // Row
    ); // Padding
  }

  // Card dengan gambar berita besar dalam Column
  Widget _buildLargeCard(Article article) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
          child: Image.network(
            article.urlToImage,
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 180,
              color: Colors.grey.shade800,
              child: const Center(child: Icon(Icons.image_not_supported, size: 50, color: Color(0xFFBDBDBD))),
            ), // Container
          ), // Image.network
        ), // ClipRRect
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                article.title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ), // Text
              const SizedBox(height: 5),
              Text(
                article.description,
                style: const TextStyle(color: Color(0xFFBDBDBD), fontSize: 14),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ), // Text
              const SizedBox(height: 5),
              Text(
                DateFormat('dd MMMM yyyy').format(DateTime.parse(article.publishedAt)),
                style: const TextStyle(color: Colors.blueAccent, fontSize: 12), // Aksen
              ), // Text
            ], // children
          ), // Column
        ), // Padding
      ], // children
    ); // Column
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Latar belakang utama
      appBar: AppBar(
        title: const Text('Jakarta News'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        // Tombol Refresh
        actions: [
          IconButton(onPressed: _fetchData, icon: const Icon(Icons.refresh)),
        ], // actions
      ), // AppBar
      // Agar halaman utama dapat di scroll
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BAGIAN 1: CUACA (WEATHER)
            FutureBuilder<ForecastResponse>(
              future: _weatherFuture,
              builder: (context, snapshot) {
                // Loading
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Container(
                    height: 300,
                    color: const Color(0xFF1A1A1A), // Latar loading gelap
                    // Menggunakan SpinKit untuk animasi loading
                    child: const Center(
                      child: SpinKitWave(color: Colors.blueAccent, size: 30.0),
                    ), // Center
                  ); // Container
                }
                // Error
                else if (snapshot.hasError) {
                  return Container(
                    height: 150,
                    color: const Color(0xFF2C1D1D), // Latar error gelap
                    padding: const EdgeInsets.all(16),
                    child: Center(
                      child: Text('Error Cuaca: ${snapshot.error}', style: const TextStyle(color: Colors.redAccent)),
                    ), // Center
                  ); // Container
                }
                // Success
                else if (snapshot.hasData && snapshot.data!.forecasts.isNotEmpty) {
                  final data = snapshot.data!;
                  // Data cuaca saat ini diambil dari item pertama di list
                  final currentForecast = data.forecasts.first;

                  return Container(
                    color: const Color(0xFF1A1A1A), // Latar cuaca gelap
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Tampilan cuaca Saat Ini
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.network(
                              'https://openweathermap.org/img/wn/${currentForecast.icon}@4x.png',
                              height: 80,
                              width: 80,
                            ), // Image.network
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Cuaca Saat Ini (Jakarta)', style: TextStyle(color: Color(0xFFBDBDBD), fontSize: 18)),
                                Text(
                                  '${currentForecast.temp.round()}°C',
                                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.blueAccent), // Aksen
                                ), // Text
                                Text(
                                  currentForecast.description.toUpperCase(),
                                  style: const TextStyle(fontSize: 16, color: Colors.white),
                                ), // Text
                              ], // children
                            ), // Column
                          ], // children
                        ), // Row
                        const SizedBox(height: 15),
                        const Text(
                          'Prakiraan Per 3 Jam:',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                        ), // Text
                        const SizedBox(height: 10),
                        // ListView horizontal untuk prakiraan per jam
                        SizedBox(
                          height: 120,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 8, // Menampilkan 8 item (24 jam)
                            itemBuilder: (context, index) {
                              return _buildHourlyForecast(data.forecasts[index]);
                            },
                          ), // ListView.builder
                        ), // SizedBox
                      ], // children
                    ), // Column
                  ); // Container
                }
                return const SizedBox.shrink(); // Tampilan default jika data null
              },
            ), // FutureBuilder

            // BAGIAN 2 & 3: BERITA
            FutureBuilder<List<Article>>(
              future: _newsFuture,
              builder: (context, snapshot) {
                // Loading
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 50.0),
                      child: SpinKitThreeBounce(color: Colors.blueAccent, size: 30.0), // Aksen
                    ), // Padding
                  ); // Center
                }
                // Error
                else if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Text('Error Berita: ${snapshot.error}', style: const TextStyle(color: Colors.redAccent)),
                    ), // Padding
                  ); // Center
                }
                // Success
                else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                  final articles = snapshot.data!;

                  // Pembagian Konten
                  final topArticle = articles.length > 0 ? articles[0] : null;
                  final popularNews = articles.length > 1 ? articles.sublist(1, articles.length > 4 ? 4 : articles.length) : [];
                  final relevantNews = articles.length > 4 ? articles.sublist(4) : [];

                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // --- BERITA UTAMA/POPULER ---
                        if (topArticle != null) ...[
                          const Text('Berita Utama', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                          const SizedBox(height: 10),
                          _buildNewsCard(topArticle, isLarge: true),
                          const Divider(height: 30, color: Color(0xFF1F1F1F)),
                        ],

                        // --- BERITA TERKINI (ListView) ---
                        if (popularNews.isNotEmpty) ...[
                          const Text('Berita Terkini', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                          const SizedBox(height: 10),
                          ...popularNews.map((article) => _buildNewsCard(article)),
                          const Divider(height: 30, color: Color(0xFF1F1F1F)),
                        ],

                        // --- BERITA RELEVAN (GridView) ---
                        if (relevantNews.isNotEmpty) ...[
                          const Text('Berita Lainnya', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                          const SizedBox(height: 10),
                          // Menggunakan GridView untuk 2 kolom
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(), // Wajib di dalam SingleChildScrollView
                            itemCount: relevantNews.length,
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2, // 2 kolom
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 0.75, // Rasio aspek card
                            ), // SliverGridDelegateWithFixedCrossAxisCount
                            itemBuilder: (context, index) {
                              final article = relevantNews[index];
                              return GestureDetector(
                                // Melihat detail berita
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => DetailScreen(article: article)),
                                  );
                                },
                                child: Card(
                                  elevation: 4,
                                  color: const Color(0xFF1F1F1F), // Latar card
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                                        child: Image.network(
                                          article.urlToImage,
                                          height: 100,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) => Container(
                                            height: 100,
                                            color: Colors.grey.shade800,
                                            child: const Center(child: Icon(Icons.image_not_supported, size: 30, color: Color(0xFFBDBDBD))),
                                          ), // Container
                                        ), // Image.network
                                      ), // ClipRRect
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                          article.title,
                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white),
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                        ), // Text
                                      ), // Padding
                                    ], // children
                                  ), // Column
                                ), // Card
                              ); // GestureDetector
                            },
                          ), // GridView.builder
                        ],
                      ], // children
                    ), // Column
                  ); // Padding
                }
                // Jika tidak ada berita
                return const Center(child: Text('Tidak ada berita ditemukan.', style: TextStyle(color: Color(0xFFBDBDBD))));
              },
            ), // FutureBuilder
          ], // children
        ), // Column
      ), // SingleChildScrollView
    ); // Scaffold
  }
}