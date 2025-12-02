import 'dart:convert';
import 'dart:io';

void main() async {
  final inputFile = File('day1/input.txt');

  int position = 50;
  int hits = 0;

  final lines = inputFile.readAsLinesSync();

  for (final move in lines) {
    final direction = move[0];
    final clicks = int.parse(move.substring(1));

    if (direction == 'L') {
      for (int i = 0; i < clicks; i++) {
        position -= 1;
        if (position % 100 == 0) hits += 1;
      }
    } else {
      for (int i = 0; i < clicks; i++) {
        position += 1;
        if (position % 100 == 0) hits += 1;
      }
    }
  }

  print(hits);
}
