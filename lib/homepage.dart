import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: ScaffoldExample());
  }
}

class ScaffoldExample extends StatefulWidget {
  const ScaffoldExample({super.key});

  @override
  State<ScaffoldExample> createState() => _ScaffoldExampleState();
}

class _ScaffoldExampleState extends State<ScaffoldExample> {
  int red = 0, yellow = 0, green = 0, counter = 0, cicleCounter = 0;

  void displayRed() {
    red = 1;
    yellow = 0;
    green = 0;
  }

  void displayYellow() {
    red = 0;
    yellow = 2;
    green = 0;
  }

  void displayGreen() {
    red = 0;
    yellow = 0;
    green = 3;
  }

  void cicleChecker() {
    if (cicleCounter == 3) {
      displayGreen();
      cicleCounter = 0;
    } else if (cicleCounter == 2) {
      displayYellow();
    } else if (cicleCounter == 1) {
      displayRed();
    }
  }

  void reset() {
    setState(() {
      counter = 0;
      red = 0;
      yellow = 0;
      green = 0;
      cicleCounter = 0;
    });
  }

  void addCounter() {
    setState(() {
      cicleCounter++;
      counter++;
      cicleChecker();
    });
  }

  void deleteCounter() {
    setState(() {
      cicleCounter++;
      counter++;
      cicleChecker();
      if (counter < 0) {
        reset();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Semáforo — Ciclos: $counter',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 500,
                  width: 200,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage('../images/$red.png'),
                    ),
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage('../images/$yellow.png'),
                    ),
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage('../images/$green.png'),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: deleteCounter,child: Text('Anterior')),
                ElevatedButton(onPressed: reset, child: Text('Reiniciar')),
                ElevatedButton(onPressed: addCounter, child: Text('Próximo')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
