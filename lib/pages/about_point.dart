import 'package:flutter/material.dart';
import 'package:map/points.dart';
import 'package:provider/provider.dart';

class AboutPoint extends StatelessWidget {
  const AboutPoint({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    Points points = context.watch<Points>();
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: () async{
            await points.deletePoint(id);
            Navigator.pop(context);
          }, icon: Icon(Icons.delete))
        ],
      ),
    );
  }
}