int _day04_1(List<String> lines) {
  int count = 0;

  for (var l in lines) {
    if (l.trim().isEmpty) continue;

    int firstColorIdx = -1;
    int lastColorIdx = -1;
    Set unique = {};
    for (int i = 0; i < l.length; i++) {
      var c = l[i]; 
      if (c != "?") {
        if (firstColorIdx == -1) firstColorIdx = i;
        lastColorIdx = i;
        unique.add(c);
      }
    }

    if (unique.isEmpty || unique.length == 1) {
      count++;
      continue;
    }

    var relevantChunk = l.substring(firstColorIdx, lastColorIdx+1);
    for (int i = unique.length; i <= relevantChunk.length; i++) {
      var targetFit = List<String>.filled(i, "");
      bool pass = true;
      for (int j = 0; j < relevantChunk.length; j++) {
        var dest = j % targetFit.length;
        if (targetFit[dest] == "" && relevantChunk[j] != "?") {
          targetFit[dest] = relevantChunk[j];
        } else if (relevantChunk[j] != "?" && targetFit[dest] != relevantChunk[j]) {
          pass = false;
          break;
        }
      }
      if (pass) {
        count += i;
        break;
      }
    }
  }

  return count;
}

int _day04_2(List<String> lines) {
  return _day04_1([lines.join("").trim()]);
}

void day04(List<String> lines) {
  print("Day 04:");
  print("  Part 1: ${_day04_1(lines)}");
  print("  Part 2: ${_day04_2(lines)}");
}
