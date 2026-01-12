import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_location_marker/flutter_map_location_marker.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';
class Carentlocation extends StatefulWidget {
  const Carentlocation({super.key});

  @override
  State<Carentlocation> createState() => _CarentlocationState();
}

class _CarentlocationState extends State<Carentlocation> {
  final MapController _mapController =MapController();
  final Location _location=Location();
  final TextEditingController _locationControlar=TextEditingController();
  bool isLoading = true;
  LatLng? _currentLocation;
  LatLng? _destination;

  Future<void>_userCurrentLocation()async{
    if(_currentLocation !=null){
      _mapController.move(_currentLocation!,15);


    }else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Current Location Not Available.")
        )
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _currentLocation ?? LatLng(0, 0),
              initialZoom: 2,
              minZoom: 0,
              maxZoom: 100,
            ),
            children: [
              TileLayer(urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
              ),
              CurrentLocationLayer(
                style: LocationMarkerStyle(
                  marker: DefaultLocationMarker(
                    child: Icon(
                      Icons.location_pin,
                      color: Colors.white,
                    ),
                  ),
                      markerSize:Size (35,35),
                markerDirection: MarkerDirection.heading
                ),
              )
            ],
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 0,
          onPressed: _userCurrentLocation,
        backgroundColor: Colors.blue,
        child: Icon(
          Icons.my_location,size: 30,
          color: Colors.white,
        ),
      ),
    );
  }
}
