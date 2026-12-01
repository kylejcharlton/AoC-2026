Map<int, int> calculateCounts(List<String> lines) {
  Map<int, int> counts = {};

  for (var l in lines) {
    if (l.trim().isEmpty) continue;

    var id = int.parse(l);
    if (counts.containsKey(id)) {
      counts[id] = counts[id]! + 1;
    } else {
      counts[id] = 1;
    }
  }

  return counts;
}

int _day01_1(List<String> lines) {
  var counts = calculateCounts(lines);
  
  var top3 = [];
  for (var i = 0; i < 3; i++) {
    for (var e in counts.entries) {
      if (top3.length <= i) {
        top3.add(e.key);
      } else if (counts[top3[i]]! < e.value) {
        top3[i] = e.key;
      }
    }
    counts.remove(top3.last);
  }

  return top3.reduce((a, b) {
    return a * b;
  });
}

int _day01_2(List<String> lines) {
  var counts = calculateCounts(lines);

  var bottom3 = [];
  for (var i = 0; i < 3; i++) {
    for (var e in counts.entries) {
      if (bottom3.length <= i) {
        bottom3.add(e.key);
      } else if (counts[bottom3[i]]! > e.value) {
        bottom3[i] = e.key;
      }
    }
    counts.remove(bottom3.last);
  }

  return bottom3.reduce((a, b) {
    return a * b;
  });
}

void day01(List<String> lines) {
  print("Day 01:");
  print("  Part 1: ${_day01_1(lines)}");
  print("  Part 2: ${_day01_2(lines)}");
}
