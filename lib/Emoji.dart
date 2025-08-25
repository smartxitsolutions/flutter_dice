import 'dart:math';
import 'package:flutter/material.dart';

class Emoji extends StatefulWidget {
  const Emoji({super.key});

  @override
  State<Emoji> createState() => _EmojiState();
}

class _EmojiState extends State<Emoji> {
  var leftDice = 5;
  var rightDice = 2;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emoji',
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),),
        backgroundColor: Colors.red,
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: (){
          var random1 = Random().nextInt(4)+1;
          var random2 = Random().nextInt(5)+1;
          setState(() {
            leftDice = random1;
            rightDice = random2;
          });
          print(leftDice);
          print("tab");
          print(rightDice);
        },
        child: Center(

          child: Row(
            children: [
              Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image(
                      image: AssetImage('images/imh$leftDice.jpg'),
                    ),
                  )
              ),
              /*Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image(
                        image: AssetImage('images/dice$rightDice.png')
                    ),
                  )
              ),*/
            ],
          ),
        ),
      ),
    );
  }
}
