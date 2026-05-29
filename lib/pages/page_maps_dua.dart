import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PageMapsDua extends StatefulWidget {
  const PageMapsDua({super.key});

  @override
  State<PageMapsDua> createState() => _PageMapsDuaState();
}

class _PageMapsDuaState extends State<PageMapsDua> {

  final Set<Marker> _markers = {};

  MapType _currentMapType = MapType.normal;

  @override
  void initState() {
    super.initState();

    // Multiple Marker
    _markers.addAll([
      const Marker(
        markerId: MarkerId("PNP"),
        position: LatLng(-0.9145679, 100.4635761),
        infoWindow: InfoWindow(title: "Politeknik Negeri Padang"),
      ),
      const Marker(
        markerId: MarkerId("UNAND"),
        position: LatLng(-0.9143, 100.4590),
        infoWindow: InfoWindow(title: "Universitas Andalas"),
      ),
      const Marker(
        markerId: MarkerId("UNP"),
        position: LatLng(-0.8900, 100.3530),
        infoWindow: InfoWindow(title: "Universitas Negeri Padang"),
      ),
      const Marker(
        markerId: MarkerId("Kos"),
        position: LatLng(-0.9237, 100.4376),
        infoWindow: InfoWindow(title: "Kos Ayah pulau"),
      ),
    ]);
  }

  void _changeMapType(MapType type) {
    setState(() {
      _currentMapType = type;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Google Maps Lengkap"),
        backgroundColor: Colors.orange,
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: LatLng(-0.9145679, 100.4635761),
              zoom: 12,
            ),
            mapType: _currentMapType,
            markers: _markers,
          ),

          Positioned(
            top: 10,
            right: 10,
            child: PopupMenuButton<MapType>(
              icon: const Icon(Icons.more_vert, color: Colors.black),
              onSelected: (MapType type) {
                _changeMapType(type);
              },
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: MapType.normal,
                  child: Text("Normal"),
                ),
                PopupMenuItem(
                  value: MapType.satellite,
                  child: Text("Satellite"),
                ),
                PopupMenuItem(
                  value: MapType.hybrid,
                  child: Text("Hybrid"),
                ),
                PopupMenuItem(
                  value: MapType.terrain,
                  child: Text("Terrain"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class PageMapsNormal extends StatefulWidget {
  const PageMapsNormal({super.key});

  @override
  State<PageMapsNormal> createState() => _PageMapsNormalState();
}

class _PageMapsNormalState extends State<PageMapsNormal> {
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();

    // Multiple Marker
    _markers.addAll([
      const Marker(
        markerId: MarkerId("PNP"),
        position: LatLng(-0.9145679, 100.4635761),
        infoWindow: InfoWindow(title: "Politeknik Negeri Padang"),
      ),
      const Marker(
        markerId: MarkerId("UNAND"),
        position: LatLng(-0.9143, 100.4590),
        infoWindow: InfoWindow(title: "Universitas Andalas"),
      ),
      const Marker(
        markerId: MarkerId("UNP"),
        position: LatLng(-0.8900, 100.3530),
        infoWindow: InfoWindow(title: "Universitas Negeri Padang"),
      ),
      const Marker(
        markerId: MarkerId("Kos"),
        position: LatLng(-0.9237, 100.4376),
        infoWindow: InfoWindow(title: "Kos Ayah pulau"),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return GoogleMap(initialCameraPosition: const CameraPosition(target: LatLng(-0.9143640771495936, 100.46616172467249), zoom: 15),
      markers: _markers,);
  }
}

class PageMapsHybrid extends StatefulWidget {
  const PageMapsHybrid({super.key});

  @override
  State<PageMapsHybrid> createState() => _PageMapsHybridState();
}

class _PageMapsHybridState extends State<PageMapsHybrid> {
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();

    // Multiple Marker
    _markers.addAll([
      const Marker(
        markerId: MarkerId("PNP"),
        position: LatLng(-0.9145679, 100.4635761),
        infoWindow: InfoWindow(title: "Politeknik Negeri Padang"),
      ),
      const Marker(
        markerId: MarkerId("UNAND"),
        position: LatLng(-0.9143, 100.4590),
        infoWindow: InfoWindow(title: "Universitas Andalas"),
      ),
      const Marker(
        markerId: MarkerId("UNP"),
        position: LatLng(-0.8900, 100.3530),
        infoWindow: InfoWindow(title: "Universitas Negeri Padang"),
      ),
      const Marker(
        markerId: MarkerId("Kos"),
        position: LatLng(-0.9237, 100.4376),
        infoWindow: InfoWindow(title: "Kos Ayah pulau"),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return GoogleMap(initialCameraPosition: const CameraPosition(target: LatLng(-0.9143640771495936, 100.46616172467249), zoom: 15),
      mapType: .hybrid,
      markers: _markers,);
  }
}

class PageMapsTerrain extends StatefulWidget {
  const PageMapsTerrain({super.key});

  @override
  State<PageMapsTerrain> createState() => _PageMapsTerrainState();
}

class _PageMapsTerrainState extends State<PageMapsTerrain> {
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();

    // Multiple Marker
    _markers.addAll([
      const Marker(
        markerId: MarkerId("PNP"),
        position: LatLng(-0.9145679, 100.4635761),
        infoWindow: InfoWindow(title: "Politeknik Negeri Padang"),
      ),
      const Marker(
        markerId: MarkerId("UNAND"),
        position: LatLng(-0.9143, 100.4590),
        infoWindow: InfoWindow(title: "Universitas Andalas"),
      ),
      const Marker(
        markerId: MarkerId("UNP"),
        position: LatLng(-0.8900, 100.3530),
        infoWindow: InfoWindow(title: "Universitas Negeri Padang"),
      ),
      const Marker(
        markerId: MarkerId("Kos"),
        position: LatLng(-0.9237, 100.4376),
        infoWindow: InfoWindow(title: "Kos Ayah pulau"),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return GoogleMap(initialCameraPosition: const CameraPosition(target: LatLng(-0.9143640771495936, 100.46616172467249), zoom: 15),
      mapType: .terrain,
      markers: _markers,);
  }
}