import 'package:flutter/material.dart';
import 'package:xo_game/XoGame.dart';
import 'package:xo_game/xo_home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: XoHomeScreen.routeName,
      routes:{
        XoHomeScreen.routeName : (_)=> XoHomeScreen(),
        XoGame.routeName : (context) {
          var player = ModalRoute.of(context)?.settings.arguments as PlayerRole;
          return XoGame(player: player);
        }
      } ,   );
  }}
      