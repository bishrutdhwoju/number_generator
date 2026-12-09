class NumberPairModel {
  final int left;
  final int right;

  NumberPairModel({required this.left, required this.right});

  // true if the left number is the bigger one
  bool get isLeftGreater => left > right;

  // Did the player pick the greater number?
  bool isCorrect({required bool leftPicked}) => leftPicked == isLeftGreater;
}
