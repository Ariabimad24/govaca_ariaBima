import 'package:flutter/material.dart';
import '../services/city_service.dart';
import '../services/api_service.dart';
import './wisata_page.dart';
import 'favorite_page.dart';
import 'login_page.dart';

class CityPage extends StatefulWidget {
  final String token;
  const CityPage({required this.token, super.key});

  @override
  State<CityPage> createState() => _CityPageState();
}

class _CityPageState extends State<CityPage> {
  List<dynamic> cities = [];
  bool isLoading = true;
  bool isLoggingOut = false;

  @override
  void initState() {
    super.initState();
    loadCities();
  }

  void loadCities() async {
    final service = CityService();
    final data = await service.fetchCities(widget.token);
    setState(() {
      cities = data;
      isLoading = false;
    });
  }

  void logout() async {
    setState(() => isLoggingOut = true);
    final api = ApiService();
    final success = await api.logout(widget.token);
    setState(() => isLoggingOut = false);

    if (success) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Logout gagal, coba lagi')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
             gradient: LinearGradient(
                colors: [Color.fromARGB(255, 59, 124, 255),
                  Color.fromARGB(255, 96, 175, 240),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          title: const Text(
            'Pilih Kota',
            style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.favorite, color: Colors.white),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FavoritePage(token: widget.token),
                ),
              ),
            ),
            isLoggingOut
                ? const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: SizedBox(
                      height: 15,
                      width: 15,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    ),
                  )
                : IconButton(
                    icon: const Icon(Icons.logout, color: Colors.white),
                    onPressed: logout,
                  ),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlueAccent, Colors.blueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
              padding: const EdgeInsets.only(top: 115),
              child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 36),
                  itemCount: cities.length,
                  itemBuilder: (context, index) {
                    final city = cities[index];
                    return GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PlacePage(
                            token: widget.token,
                            cityId: city['id'],
                            cityName: city['city_name'],
                          ),
                        ),
                      ),
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ListTile(
                          leading: const Icon(
                            Icons.location_on,
                            color: Color(0xFFFF9800),
                            size: 30,
                          ),
                          title: Text(
                            city['city_name'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 18,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    );
                  },
                ),
            ),
      ),
    );
  }
}
