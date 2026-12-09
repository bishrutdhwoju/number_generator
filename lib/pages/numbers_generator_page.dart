import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:number_generator/models/number_pair_model.dart';
import 'package:number_generator/widgets/my_button_widget.dart';
import 'package:number_generator/widgets/number_button_widget.dart';

class NumbersGeneratorPage extends StatefulWidget {
  const new({super.key});

  @override
  State<NumbersGeneratorPage> createState() => _NumbersGeneratorPageState();
}

class _NumbersGeneratorPageState extends State<NumbersGeneratorPage> {
  // Variables
  static const int totalRounds = 10;
  final Random _random = Random();

  late NumberPairModel pair;
  int correct = 0;
  int incorrect = 0;

  int get roundsPlayed => correct + incorrect;
  bool get gameOver => roundsPlayed >= totalRounds;
  bool get won => correct > incorrect;

  // Runs once when the screen opens
  @override
  void initState() {
    super.initState();
    _generatePair();
  }

  // Two different random numbers (1-100)
  void _generatePair() {
    final int left = _random.nextInt(100) + 1;
    int right;
    do {
      right = _random.nextInt(100) + 1;
    } while (right == left);
    pair = NumberPairModel(left: left, right: right);
  }

  // A number button was pressed
  void onNumberPressed(bool leftPressed) {
    if (gameOver) return;

    setState(() {
      if (pair.isCorrect(leftPicked: leftPressed)) {
        correct++;
      } else {
        incorrect++;
      }
      _generatePair();
    });
  }

  // Reset everything
  void onReset() {
    setState(() {
      correct = 0;
      incorrect = 0;
      _generatePair();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Number Generator"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Round $roundsPlayed / $totalRounds"),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                NumberButtonWidget(
                  number: pair.left,
                  onPressed: gameOver ? null : () => onNumberPressed(true),
                ),
                NumberButtonWidget(
                  number: pair.right,
                  onPressed: gameOver ? null : () => onNumberPressed(false),
                ),
              ],
            ),
            SizedBox(height: 40),
            Text("Result", style: TextStyle(fontSize: 22)),
            Text("Correct: $correct", style: TextStyle(fontSize: 18)),
            Text("Incorrect: $incorrect", style: TextStyle(fontSize: 18)),
            if (gameOver)
              Padding(
                padding: EdgeInsets.only(top: 20),
                child: Text(
                  won ? "You Won!" : "You Lost",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
              ),
            SizedBox(height: 30),
            MyButtonWidget(text: "Reset", onPressed: onReset),
          ],
        ),
      ),
    );
  }
}
