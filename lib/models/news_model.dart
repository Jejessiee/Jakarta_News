// Model untuk satu artikel berita
class Article {
  // Fields dideklarasikan sebagai final untuk memastikan agar data tidak dapat diubah
  final String title;
  final String description;
  final String url;
  final String urlToImage;
  final String publishedAt;
  final String content;

  // Constructor
  Article({
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
  });

  // Factory Constructor 'fromJson' untuk menerima input Map (JSON)
  factory Article.fromJson(Map<String, dynamic> json) {
    // Memberikan nilai default string kosong untuk mencegah crash Null safety
    return Article(
      // Jika data Null, maka yang akan diambil adalah alternatifnya
      title: json['title'] ?? 'Tanpa Judul',
      description: json['description'] ?? 'Tanpa Deskripsi',
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'] ?? 'https://via.placeholder.com/600x400',
      publishedAt: json['publishedAt'] ?? '2025-01-01T00:00:00Z',
      content: json['content'] ?? 'Lihat sumber asli untuk detail.',
    );
  }
}

// Model untuk menampung seluruh respons berita
class NewsResponse {
  // Daftar (List) dari object Article
  final List<Article> articles;

  // Constructor
  NewsResponse({required this.articles});

  // Factory Constructor 'fromJson'
  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    // Untuk mengambil data dari 'articles' pada JSON dalam bentuk List
    final articlesList = (json['articles'] as List)
        // Looping untuk mengubah setiap artikel ke dalam object Article
        .map((i) => Article.fromJson(i))

        // Mengubah hasilnya menjadi bentuk List
        .toList();

    return NewsResponse(articles: articlesList);
  }
}