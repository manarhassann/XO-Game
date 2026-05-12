import 'dart:async';

import 'package:flutter/material.dart';
import 'package:xo_game/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
enum PlayerRole{ X ("X"), O ("O");
final String value;
const PlayerRole(this.value);
}

class XoGame extends StatefulWidget {
  static const String routeName = "xoGame";

  PlayerRole player ;

   XoGame({required this.player, super.key});

  @override
  State<XoGame> createState() => _XoGameState();
}



class _XoGameState extends State<XoGame> {
  List<PlayerRole?> plays = List.filled(9, null);
  late String displayMessage ="Player ${widget.player.value}’s Turn" ;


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
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 16,
            children: [
              TimerWidget(),

              Text(
                "Player ${widget.player.value}’s Turn",
                style: TextStyle(
                  fontSize: 32, fontWeight: FontWeight.bold,
                  color: white,

                ),),
              Expanded(child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Stack(
                  children: [
                    Column(
                      children: [
                        Spacer(),
                        Divider(thickness: 2,),
                        Spacer(),
                        Divider(thickness: 2,),
                        Spacer(),
                      ],
                    ),
                    Row(
                      children: [
                        Spacer(),
                        VerticalDivider(thickness: 2,),
                        Spacer(),
                        VerticalDivider(thickness: 2,),
                        Spacer(),
                      ],
                    ),
                    Column(
                      children: [
                        Expanded(child: Row(
                          children: [
                            XOButton(onPress: onItemPress,
                              index: 0,
                              currentValue: plays[0],),
                            XOButton(onPress: onItemPress,
                              index: 1,
                              currentValue: plays[1],),
                            XOButton(onPress: onItemPress,
                              index: 2,
                              currentValue: plays[2],),
                          ],
                        )),
                        Expanded(child: Row(
                          children: [
                            XOButton(onPress: onItemPress,
                              index: 3,
                              currentValue: plays[3],),
                            XOButton(onPress: onItemPress,
                              index: 4,
                              currentValue: plays[4],),
                            XOButton(onPress: onItemPress,
                              index: 5,
                              currentValue: plays[5],),
                          ],
                        )),
                        Expanded(child: Row(
                          children: [
                            XOButton(onPress: onItemPress,
                              index: 6,
                              currentValue: plays[6],),
                            XOButton(onPress: onItemPress,
                              index: 7,
                              currentValue: plays[7],),
                            XOButton(onPress: onItemPress,
                              index: 8,
                              currentValue: plays[8],),
                          ],
                        )),

                      ],
                    )
                  ],
                ),
              ))
            ],
          ),
        ),

      ),
    );
  }

  void onItemPress(int index) {
    if (plays[index] != null) return;
    plays[index] = widget.player;
    bool isWin = checkWin();
    if (isWin){
      plays = List.filled(9, null);
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Player ${widget.player.value} Wins", style: TextStyle(
            fontWeight: FontWeight.bold,
            color: white,
            fontSize: 24,
          ),
          textAlign: TextAlign.center,),
          backgroundColor:Colors.green ,
          ));
    }
    bool isDraw = checkDraw();
    if(isDraw){
        plays = List.filled(9, null);
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Game Ended With Draw", style: TextStyle(
              fontWeight: FontWeight.bold,
              color: white,
              fontSize: 24,
            ),
              textAlign: TextAlign.center,),
              backgroundColor:Colors.red ,
            ));

    }
    if (widget.player == PlayerRole.X) {
      widget.player = PlayerRole.O;
    } else {
      widget.player = PlayerRole.X;
    }
    setState(() {

    });
  }

  bool checkWin() {
    return
      (plays[0] == plays[1] && plays[1] == plays[2] && plays[0]!= null)||
          (plays[3] == plays[4] && plays[4] == plays[5] && plays[3]!= null)||
          (plays[6] == plays[7] && plays[7] == plays[8] && plays[6]!= null)||
          (plays[0] == plays[3] && plays[3] == plays[6] && plays[0]!= null)||
          (plays[1] == plays[4] && plays[4] == plays[7] && plays[1]!= null)||
          (plays[2] == plays[5] && plays[5] == plays[8] && plays[2]!= null)||
          (plays[0] == plays[4] && plays[4] == plays[8] && plays[0]!= null)||
          (plays[2] == plays[4] && plays[4] == plays[6] && plays[2]!= null) ;



  }

  bool checkDraw() {
    for (int i = 0 ; i < plays.length ; i++){
        if(plays[i] == null){
          return false;
        }
      }
    return true;
  }
}
class XOButton extends StatelessWidget {
  PlayerRole? currentValue ;
  int index ;
  Function(int) onPress ;
   XOButton({this.currentValue,required this.onPress,required this.index,super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(child: InkWell(
      onTap: (){
        onPress(index);
      },
      child: switch(currentValue){
          null => SizedBox(width: double.infinity, height: double.infinity,),
          PlayerRole.X => SvgPicture.asset("assets/images/X.svg"),
        
          PlayerRole.O =>SvgPicture.asset("assets/images/O.svg") ,
        },
    ),
    );
  }
}
class TimerWidget extends StatefulWidget {
  const TimerWidget({super.key});

  @override
  State<TimerWidget> createState() => _TimerWidgetState();
}

class _TimerWidgetState extends State<TimerWidget> {
  late String timerDisplayMessage ="00 : 00" ;

  int seconds = 0;
  @ override
  void initState(){
    super.initState();
    Timer.periodic(Duration(seconds: 1), (time){
      seconds++;
      int minutes = seconds ~/ 60 ;
      int secondRemaining = seconds % 60;
      String minutesFormat = minutes.toString();
      if(minutes.toString().length == 1){
        minutesFormat =  "0$minutes";
      }

      String secondsFormat = secondRemaining.toString();
      if(secondRemaining.toString().length == 1){
        secondsFormat =  "0$secondRemaining";
      }
      timerDisplayMessage = "$minutesFormat:$secondsFormat";
      setState(() {

      });
    });
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        width: double.infinity,
        alignment: Alignment.center,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(timerDisplayMessage, style:
        TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: black,
        ),),
      ),
    );
  }
}

