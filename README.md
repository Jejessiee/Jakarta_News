# news

Jakarta News
Sebuah aplikasi mobile sederhana yang dibuat menggunakan Flutter untuk menampilkan berita terkini di Indonesia dan data cuaca real-time untuk Jakarta. Aplikasi ini dibangun dengan arsitektur modular (Model-Service-UI) dan mengambil data dari dua API publik: NewsAPI dan OpenWeatherMap.

Fitur Utama:
- Integrasi API Ganda: Mengambil data cuaca dan berita secara bersamaan.
- Tampilan Dinamis:
  1. Cuaca: Menampilkan suhu saat ini dan prakiraan per 3 jam dalam ListView horizontal.
  2. Berita: Membagi konten berita menjadi "Berita Utama" (kartu besar), "Berita Terkini" (ListView), dan "Berita Lainnya" (GridView).
- Indikator Status: Menampilkan loading spinner (flutter_spinkit) saat data diambil dan pesan error yang jelas jika terjadi kegagalan.
- Navigasi: Pengguna dapat mengetuk card berita untuk membuka layar detail.
- Arsitektur Modular, dimana kode diorganisir ke dalam tiga lapisan terpisah:
  1. Model: Struktur data
  2. Service: Logika pengambilan data.
  3. UI (Screens): Tampilan.

Struktur Proyek:
lib/
├── models/
│   ├── news_model.dart     # Model untuk data Artikel Berita
│   └── weather_model.dart  # Model untuk data Prakiraan Cuaca
│
├── service/
│   └── api_service.dart    # (Nama folder sesuai impor Anda)
│                           # Logika untuk memanggil HTTP API
│
├── screens/
│   ├── home_screen.dart    # Layar utama (Cuaca + Daftar Berita)
│   └── detail_screen.dart  # Layar detail artikel
│
└── main.dart               # Titik masuk utama aplikasi

Dependencies
Proyek ini menggunakan paket pihak ketiga berikut (dari pubspec.yaml):
1. http: Untuk melakukan panggilan jaringan (HTTP GET) ke API.
2. intl: Digunakan untuk memformat timestamp (waktu) dari API cuaca dan berita.
3. flutter_spinkit: Menyediakan animasi loading yang menarik saat FutureBuilder sedang menunggu data.

Daftar API yang digunakan:
1. NewsAPI: Daftar melalui https://newsapi.org/v2
2. OpenWeatherMap: Daftar di https://api.openweathermap.org/data/2.5.

Cara Menjalankan:
1. Pastikan Anda telah menambahkan API key Anda di lib/service/api_service.dart.
2. Buka terminal di root proyek.
3. Instal dependensi dengan "flutter pub get".
4. Jalankan aplikasi dan pastikan emulator berjalan atau perangkat terhubung dengan "flutter run".