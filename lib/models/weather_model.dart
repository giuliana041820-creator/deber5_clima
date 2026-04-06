class Weather {
  final String cityName;
  final double temperature;
  final String description;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.description,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    print('Parseando Weather: $json');
    final cityName = json['name'];
    final temp = json['main']['temp'];
    final desc = json['weather'][0]['description'];
    print('cityName: $cityName, temp: $temp, desc: $desc');
    return Weather(
      cityName: cityName,
      temperature: temp.toDouble(),
      description: desc,
    );
  }
}
