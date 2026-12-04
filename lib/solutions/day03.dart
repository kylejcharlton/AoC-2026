import 'dart:math';

int _countSquares(List<List<String>> map, int i, int j) {
  if (map[i][j] != "#") return 0;

  int count = 0;
  for (int k = 1; i + k < map.length; k++) {
    if (j + k >= map[i].length) break;

    if (map[i][j + k] == "#" &&
        map[i + k][j + k] == "#" &&
        map[i + k][j] == "#") {
      count++;
    }
  }

  return count;
}

int _countSquares2(List<List<String>> map, int i, int j) {
  int count = 0;
  for (int k = 1; i + k < map.length; k++) {
    if (j + k >= map[i].length) break;

    for (int l = 0; l < k; l++) {
      if (map[i + l][j] == "#" &&
          map[i][j + k - l] == "#" &&
          map[i + k - l][j + k] == "#" &&
          map[i + k][j + l] == "#") {
        count++;
      }
    }
  }

  return count;
}

int _day03_1(List<List<String>> map) {
  int count = 0;
  for (var i = 0; i < map.length; i++) {
    for (var j = 0; j < map[i].length; j++) {
      count += _countSquares(map, i, j);
    }
  }
  return count;
}

int _day03_2(List<List<String>> map) {
  int count = 0;
  for (var i = 0; i < map.length; i++) {
    for (var j = 0; j < map[i].length; j++) {
      count += _countSquares2(map, i, j);
    }
  }
  return count;
}

void day03(List<String> lines) {
  List<List<String>> map = [];

  for (var i = 0; i < lines.length; i++) {
    var trimmed = lines[i].trim();
    if (trimmed.isEmpty) continue;
    map.add(trimmed.split(""));
  }

  print("Day 03:");
  print("  Part 1: ${_day03_1(map)}");
  print("  Part 2: ${_day03_2(map)}");
}
