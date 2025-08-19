import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_report/viewmodel/WeatherViewModel.dart';

import '../network/network_api_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final WeatherViewmodel viewModel = WeatherViewmodel();

  String result = '';
  TextEditingController locationController =
      TextEditingController(text: 'Coimbatore');

  @override
  void initState() {
    viewModel.fetchWeather(locationController.text);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ChangeNotifierProvider<WeatherViewmodel>(
        create: (_) => viewModel,
        child: Consumer<WeatherViewmodel>(
          builder: (context, viewModel, _) {
            return Container(
              alignment: Alignment.topCenter,
              child: Column(
                children: [
                  const SizedBox(
                    height: 30,
                  ),
                  const Text(
                    'Weather',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 25,
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  enterLocation(),
                  const SizedBox(
                    height: 30,
                  ),

                  const Text(
                    'Report',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(
                    height:20,
                  ),
                  weatherDetails()
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget enterLocation() {
    return Container(
      padding: const EdgeInsets.all(8),
      width: 300,
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 48, // set common height
              child: TextField(
                controller: locationController,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  // color: Color(0xFFFFFFFF), // text color
                ),
                decoration: InputDecoration(
                  hintText: "Enter location",
                  filled: true,
                  // fillColor: const Color(0xFF071122), // background for textfield
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  // hintStyle: const TextStyle(color: Colors.white70),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            height: 48, // same height as TextField
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFF071122), // button background
                foregroundColor: Colors.white, // text color
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                viewModel.fetchWeather(locationController.text);
              },
              child: const Text(
                'Submit',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget weatherDetails() {
    switch (viewModel.weatherReport.status) {
      case Status.LOADING:
        return const Center(child: Text('Loading...'));

      case Status.ERROR:
        return const Center(child: Text("Error"));

      case Status.COMPLETED:
        final weather = viewModel.weatherReport.data!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /*Image.network(
              weather.current.iconUrl,
              width: 200,
              height: 200,
              fit: BoxFit.cover, // fill, contain, cover, etc.
            ),*/
            Text('Location: ${weather.location.name}'),
            Text('Temperature: ${weather.current.tempC}°C'),
            Text('Condition: ${weather.current.conditionText}'),
            Text('Latitude: ${weather.location.lat}'),
            Text('Longitude: ${weather.location.lon}'),
            Text('Region: ${weather.location.region}'),
          ],
        );

      default:
        return const SizedBox();
    }
  }
}
