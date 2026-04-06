import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../services/favorite_service.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  final WeatherService _weatherService = WeatherService();
  final FavoriteService _favoriteService = FavoriteService();

  String? _currentCity;
  double? _currentTemp;
  String? _currentDesc;
  List<String> _favorites = [];
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favs = await _favoriteService.getFavorites();
    setState(() {
      _favorites = favs;
    });
  }

  Future<void> _consultarClima() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final weather = await _weatherService.fetchWeather(
        _controller.text.trim(),
      );
      setState(() {
        _currentCity = weather.cityName;
        _currentTemp = weather.temperature;
        _currentDesc = weather.description;
      });
    } catch (e) {
      setState(() {
        _error = 'No se encontró la ciudad';
        _currentCity = null;
        _currentTemp = null;
        _currentDesc = null;
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _guardarEnFavoritos() async {
    if (_currentCity != null) {
      await _favoriteService.addFavorite(_currentCity!);
      _loadFavorites();
    }
  }

  Future<void> _eliminarFavorito(String city) async {
    await _favoriteService.removeFavorite(city);
    _loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("App de Clima")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Text(
                "Ingresa la Ciudad",
                style: TextStyle(color: Colors.grey),
              ),
              TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  hintText: "Ej: santiago",
                  border: UnderlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: _loading ? null : _consultarClima,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.deepPurple,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 12,
                    ),
                  ),
                  child: _loading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text(
                          "Consultar Clima",
                          style: TextStyle(fontSize: 16),
                        ),
                ),
              ),
              const SizedBox(height: 20),
              if (_error != null)
                Center(
                  child: Text(
                    _error!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              if (_currentCity != null && _error == null)
                Center(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/weather.png',
                            width: 32,
                            height: 32,
                            errorBuilder: (c, e, s) =>
                                const Icon(Icons.cloud, size: 32),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Ciudad: $_currentCity",
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _currentTemp != null
                            ? "${_currentTemp!.toStringAsFixed(1)}°C"
                            : '',
                        style: const TextStyle(fontSize: 18),
                      ),
                      Text(
                        _currentDesc ?? '',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: _guardarEnFavoritos,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.deepPurple,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                        ),
                        child: const Text(
                          "Guardar en Favoritos",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 30),
              const Divider(),
              const SizedBox(height: 10),
              Row(
                children: const [
                  Icon(Icons.wb_sunny, color: Colors.amber),
                  SizedBox(width: 8),
                  Text(
                    "Ciudades Favoritas",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ..._favorites.map(
                (city) => Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    title: Text(city),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _eliminarFavorito(city),
                    ),
                    onTap: () {
                      _controller.text = city;
                      _consultarClima();
                    },
                  ),
                ),
              ),
              if (_favorites.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Text("No hay ciudades favoritas"),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
