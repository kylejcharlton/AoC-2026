import 'dart:io';
import 'package:aoc2026/solutions.dart';

List<String> readLines(String path) {
  return File(path).readAsStringSync().split("\n");
}

void main(List<String> arguments) {
  if (arguments.isEmpty) {
    print(
      "Specify which day's solution you would like to run. (e.g. `dart run aoc_2026 01`)",
    );
  } else if (arguments.length > 1) {
    print("Invalid number of arguments specified.");
  } else {
    switch (int.tryParse(arguments.first)) {
      case 1:
        day01(readLines("input/day01.txt"));
      case 2:
        day02(readLines("input/day02.txt"));
      case 3:
        day03(readLines("input/day03.txt"));
      case 4:
        day04(readLines("input/day04.txt"));
      case 5:
        day05(readLines("input/day05.txt"));
      default:
        print("Unknown argument.");
    }
  }
}
