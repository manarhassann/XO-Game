import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:xo_game/XoGame.dart';

import 'colors.dart';

class XoHomeScreen extends StatelessWidget {
  static const String routeName = "xoHome";
  const XoHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            skyBlue,
            cyan
          ],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          )
      ),
      child: Scaffold(
        backgroundColor:Colors.transparent,
        body: Column(
          children: [
            Expanded(child: Stack(
              children: [
                SvgPicture.asset("assets/images/Group 4.svg" , width: double.infinity ,
                  height: double.infinity,
                  fit: BoxFit.cover,
                )
              ],
            )),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                spacing: 16,
                children: [
                  Expanded(child: InkWell(
                    onTap: (){
                      Navigator.pushReplacementNamed(context,
                          XoGame.routeName ,
                          arguments:PlayerRole.X );


                    },
                    child: AspectRatio(
                      aspectRatio:1 ,
                      child: Container(
                        padding: EdgeInsets.all(32),
                        decoration: BoxDecoration(
                          color: white ,
                          borderRadius: BorderRadius.circular(32.0)
                        ),
                          child: SvgPicture.asset("assets/images/X.svg")),
                    ),
                  )),

                  Expanded(child: InkWell(
                    onTap: (){
                      Navigator.pushReplacementNamed(context,
                          XoGame.routeName ,
                          arguments:PlayerRole.O );
                    },
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Container(
                        padding: EdgeInsets.all(32),
                          decoration: BoxDecoration(
                              color: white ,
                              borderRadius: BorderRadius.circular(32.0)
                          ),
                          child: SvgPicture.asset("assets/images/O.svg")),
                    ),
                  )),
                ],
              ),
            )
          ],
        ),

      ),
    );
  }
}
