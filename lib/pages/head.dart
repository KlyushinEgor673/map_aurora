import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:map/points.dart';
import 'package:provider/provider.dart';

class Head extends StatefulWidget {
  const Head({super.key});

  @override
  State<Head> createState() => _HeadState();
}

class _HeadState extends State<Head> {
  bool isAdd = false;
  Color _colorFloatingButton = Colors.deepOrangeAccent;

  @override
  Widget build(BuildContext context) {
    List<Marker> markers = [];
    Points points = context.watch<Points>();
    for (Map point in points.values){
      markers.add(Marker(point: LatLng(point['latitude'], point['longitude']), child: GestureDetector(
        child: Icon(Icons.location_pin),
        onTap: (){
          Navigator.pushNamed(context, '/aboutPoint', arguments: {'id': point['id']});
        },
      )));
    }
    return Scaffold(
      backgroundColor: Colors.white,
      body: FlutterMap(
        options: MapOptions(
          initialZoom: 12,
          initialCenter: LatLng(56.326797, 44.006516),
          onTap: (tapPosition, point){
            if (isAdd){
              setState(() {
                _colorFloatingButton = Colors.deepOrangeAccent;
                isAdd = false;
              });
              Navigator.pushNamed(context, '/addPoint', arguments: {'latitude': point.latitude, 'longitude': point.longitude});
            }
          }
        ),
        children: [
          TileLayer(
            urlTemplate:   'https://{s}.tile.openstreetmap.fr/hot/{z}/{x}/{y}.png', //'https://{s}.tile.openstreetmap.fr/osmfr/{z}/{x}/{y}.png',  
            userAgentPackageName: 'com.example.app',
          ),
          MarkerLayer(markers: markers)
        ]),
      floatingActionButton: GestureDetector(
        child: Container(
            height: 75,
            width: 75,
            decoration: BoxDecoration(
              color: _colorFloatingButton,
              borderRadius: BorderRadius.circular(25)
            ),
          ),
          onTap: (){
            setState(() {
              isAdd = !isAdd;
              if (_colorFloatingButton == Colors.deepOrangeAccent){
                _colorFloatingButton = const Color.fromARGB(255, 192, 82, 48);
              } else{
                _colorFloatingButton = Colors.deepOrangeAccent;
              }
            });
          },
      ),
    );
  }
}