import 'package:flutter/material.dart';
import 'package:image_picker_aurora/image_picker_aurora.dart';
import 'package:map/pages/about_point.dart';
import 'package:map/pages/add_point.dart';
import 'package:map/pages/head.dart';
import 'package:map/points.dart';
import 'package:provider/provider.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  Points points = Points();
  await points.initValues();
  setUpDefaultAuroraCameraDelegate(navigatorKey);
  runApp(ChangeNotifierProvider(
    create: (context) => points,
    child: MaterialApp(
      navigatorKey: navigatorKey,
    onGenerateRoute: (settings){
      switch (settings.name) {
        case '/':
          return PageRouteBuilder(pageBuilder: (_, __, ___) => Head(), transitionDuration: Duration.zero);
        case '/addPoint':
          Map args = settings.arguments as Map;
          return PageRouteBuilder(pageBuilder: (_, __, ___) => AddPoint(latitude: args['latitude'], longitude: args['longitude'],), transitionDuration: Duration.zero);
        case '/aboutPoint':
          Map args = settings.arguments as Map;
          return PageRouteBuilder(pageBuilder: (_, __, ___) => AboutPoint(id: args['id']), transitionDuration: Duration.zero);
        default:
          return null;
      }
    },)  
  ));
}
