import 'dart:io';

void main() async {
  final inputFile = File('day1/input.txt');
  final List<String> input = await inputFile.readAsLines();

  int position = 50;
  int hits = 0;
  for (final move in input) {
    final direction = move[0];
    final clicks = int.parse(move.substring(1));

    if (direction == 'L') {
      position -= clicks;
    } else {
      position += clicks;
    }

    if (position % 100 == 0) hits += 1;
  }

  print(hits);
}
