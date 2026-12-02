import 'dart:collection';

var roygbiv = HashMap<String, int>.from({
  "r": 0,
  "o": 1,
  "y": 2,
  "g": 3,
  "b": 4,
  "v": 5,
});

int _day02_1(String line) {
  var index = 0;
  var dist = 0;
  for (var c in line.split('')) {
    var nextIndex = roygbiv[c]!;
    if (index >= nextIndex) index -= 6;
    dist += nextIndex - index;
    index = nextIndex;
  }

  return dist;
}

int _day02_2(String line) {
  var counts = HashMap<String, int>.from({
    "r": 0,
    "o": 0,
    "y": 0,
    "g": 0,
    "b": 0,
    "v": 0,
  });

  for (var c in line.split("")) {
    counts[c] = counts[c]! + 1;
  }

  var dist = counts["r"]! * 6;
  var diff = 5;
  for (var key in "vbgyo".split("")) {
    if (counts[key]! == 0) {
      diff -= 1;
      continue;
    }

    dist += diff + ((counts[key]! - 1) * 6);
    diff = 5;
  }

  return dist;
}

void day02(List<String> lines) {
  print("Day 02:");
  print("  Part 1: ${_day02_1(lines[0])}");
  print("  Part 2: ${_day02_2(lines[0])}");
}
