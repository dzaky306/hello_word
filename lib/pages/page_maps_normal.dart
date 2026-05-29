import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/material.dart';

class PageMapsNormal extends StatefulWidget {
  const PageMapsNormal({super.key});

  @override
  State<PageMapsNormal> createState() => _PageMapsNormalState();
}

class _PageMapsNormalState extends State<PageMapsNormal> {
  final Set<Marker> _markers = {};

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _markers.add(
      Marker(
        markerId: const MarkerId("Campus"),
        position: const LatLng(-0.9145679, 100.4635761),
        infoWindow: const InfoWindow(title: "Kampus PNP"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GoogleMap(initialCameraPosition: const CameraPosition(target: LatLng(-0.9143640771495936, 100.46616172467249), zoom: 15),
      markers: _markers,);
  }
}