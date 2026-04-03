import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shimmer/shimmer.dart';
import 'package:weather_app/service/api_service.dart';
import 'package:weather_app/service/location_service.dart';
import 'package:weather_app/widgets/body_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Position? position;
  @override
  void initState() {
    super.initState();
    LocationService.getUserCurrentLocation().then((value) {
      position = value;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: position == null
          ? Center(
              child: CircularProgressIndicator(),
            )
          : FutureBuilder(
              future: ApiService.getWeather(
                  latitude: position?.latitude ?? 0,
                  longtitude: position?.longitude ?? 0),
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return Center(
                      child: Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.white,
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white),
                    ),
                  ));
                } else if (snap.hasError) {
                  return Center(
                    child: Text(snap.error.toString()),
                  );
                } else if (snap.hasData) {
                  return Center(child: BodyWidget(data: snap.data ?? {}));
                } else {
                  return SizedBox();
                }
              }),
    );
  }
}
