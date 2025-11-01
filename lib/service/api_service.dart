import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';
import '../models/weather_model.dart';

class ApiService {
  // URL dasar API
  static const String _newsBaseUrl = 'https://newsapi.org/v2';
  static const String _weatherBaseUrl = 'https://api.openweathermap.org/data/2.5'; // REVISI

  // Set Lokasi (Jakarta)
  static const double _latitude = -6.2088;
  static const double _longitude = 106.8456;

  // Key API
  static const String _newsApiKey = '5c6655863dd3498698b9ac83d485fce4';
  static const String _weatherApiKey = '6665e54eed8efb9a21fd58afe2e1e231';

  // Helper untuk menangani response
  static dynamic _handleResponse(http.Response response) {
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 401) {
      throw Exception('Error 401: Unauthorized. Pastikan API Key Anda valid dan sudah aktif.');
    } else {
      throw Exception('Gagal memuat data. Status Code: ${response.statusCode}');
    }
  }

  // API Cuaca (Weather) menggunakan endpoint / forecast
  static Future<ForecastResponse> fetchWeather() async {

    if (_weatherApiKey.contains('PASTE_')) {
      throw Exception('API Key Cuaca (_weatherApiKey) belum dimasukkan');
    }

    // Membangun URL lengkap yang akan dipanggil
    final weatherUrl = Uri.parse(
        '$_weatherBaseUrl/forecast?lat=$_latitude&lon=$_longitude&units=metric&appid=$_weatherApiKey');

    // Penanganan Error
    // Melakukan pemanggilan jaringan, jika berhasil akan mengirim response dan memparsing JSON ke object
    try {
      final response = await http.get(weatherUrl);
      final jsonResponse = _handleResponse(response);
      return ForecastResponse.fromJson(jsonResponse);
    }
    // Jika gagal, maka akan melempar exception (ERROR)
    catch (e) {
      throw Exception('Gagal fetchWeather: $e');
    }
  }

  // API Berita (News)
  static Future<List<Article>> fetchTopHeadlines() async {

    if (_newsApiKey.contains('PASTE_')) {
      throw Exception('API Key Berita (_newsApiKey) belum dimasukkan');
    }

    // Menggunakan 'everything' dan query 'q=indonesia' untuk mendapatkan berita di Indonesia
    final newsUrl = Uri.parse(
        '$_newsBaseUrl/everything?q=indonesia&language=id&sortBy=publishedAt&apiKey=$_newsApiKey');


    try {
      final response = await http.get(newsUrl);
      final jsonResponse = _handleResponse(response);

      if (jsonResponse['status'] == 'error') {
        throw Exception('Gagal memuat berita (dari API): ${jsonResponse['message']}');
      }

      final List<dynamic> articlesJson = jsonResponse['articles'];
      return articlesJson.map((item) => Article.fromJson(item)).toList();

    } catch (e) {
      throw Exception('Gagal memuat data berita: $e');
    }
  }
}