// Model untuk satu data prakiraan cuaca
class WeatherForecast {
  final int dt; // Timestamp (waktu prakiraan)
  final double temp; // Suhu
  final String description; // Deskripsi
  final String icon; // Kode ikon cuaca

  // Constructor
  WeatherForecast({
    required this.dt,
    required this.temp,
    required this.description,
    required this.icon,
  });

  // Factory Constructor untuk menerima list dari JSON dan mengubah data menjadi object WeatherForecast
  factory WeatherForecast.fromJson(Map<String, dynamic> json) {
    return WeatherForecast(
      dt: json['dt'] as int,
      // Suhu ('temp') betada di dalam nested object 'main'
      temp: (json['main']['temp'] as num).toDouble(),

      // Description dan icon berada di dalam array 'weather' pada item pertama [0]
      description: json['weather'][0]['description'] as String,
      icon: json['weather'][0]['icon'] as String,
    );
  }
}

// Model untuk menampung seluruh respons / forecast
class ForecastResponse {
  // Daftar (List) dari object WeatherForecast
  final List<WeatherForecast> forecasts;

  // Constructor
  ForecastResponse({required this.forecasts});

  // Factory Constructor 'fromJson'
  factory ForecastResponse.fromJson(Map<String, dynamic> json) {
    // Respons / forecast memiliki data di dalam 'list'
    final forecastList = (json['list'] as List)
        .map((item) => WeatherForecast.fromJson(item))
        .toList();

    return ForecastResponse(forecasts: forecastList);
  }
}