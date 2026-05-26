class WeatherModel {
  final String cityName;
  final DateTime date;
  final double temp;
  final double minTemp;
  final double maxTemp;
  final String weatherStateName;
  final String? image;

  WeatherModel({
    required this.cityName,
    required this.date,
    required this.temp,
    required this.minTemp,
    required this.maxTemp,
    required this.weatherStateName,
    this.image,
  });

  // ignore: strict_top_level_inference
  factory WeatherModel.fromJson(json) {
    return WeatherModel(
      cityName: json["location"]["name"],
      date: DateTime.parse(json["location"]["localtime"]),
      // تحويل القيم لـ double بشكل آمن
      temp: (json["current"]["temp_c"] as num).toDouble(),
      minTemp: (json["forecast"]["forecastday"][0]["day"]["mintemp_c"] as num)
          .toDouble(),
      maxTemp: (json["forecast"]["forecastday"][0]["day"]["maxtemp_c"] as num)
          .toDouble(),
      weatherStateName: json["current"]["condition"]["text"],
      image: json["current"]["condition"]["icon"],
    );
  }
}
