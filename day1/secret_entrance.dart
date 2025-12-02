import 'dart:convert';
import 'dart:io';

void main() async {
  final inputFile = File('day1/input.txt');

  int position = 50;
  int hits = 0;

  // Use a Stream to read the file line by line, which is more memory efficient
  Stream<String> lines =
      inputFile.openRead().transform(utf8.decoder).transform(LineSplitter());

  await for (final move in lines) {
    if (move.isEmpty) continue;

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
