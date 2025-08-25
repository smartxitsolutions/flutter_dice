import 'dart:math';
import 'package:flutter/material.dart';

class Colorchange extends StatefulWidget {
  const Colorchange({super.key});

  @override
  State<Colorchange> createState() => _ColorchangeState();
}

class _ColorchangeState extends State<Colorchange> {
  Color color = Colors.yellow;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dicee',
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 300,
              height: 300,
              color: color, //value of color which we will change by pressing buttons
            ),

            /* Below Row of Button when pressed will fire up
                the setState and the state of our default color variable will
                change according to Button which is pressed
             */
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                MaterialButton(
                  color: Colors.red,
                  child: Text("Red"),
                  onPressed: () {
                    setState(() {
                      color = Colors.red;
                    });
                  },
                ),
                MaterialButton(
                  color: Colors.green,
                  child: Text("Green"),
                  onPressed: () {
                    setState(() {
                      color = Colors.green;
                    });
                  },
                ),
                MaterialButton(
                  color: Colors.blue,
                  child: Text("Blue"),
                  onPressed: () {
                    setState(() {
                      color = Colors.blue;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
