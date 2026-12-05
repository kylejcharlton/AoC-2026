Set<int> part2Results = {};

int _day05_1(List<String> buttons) {
  return _go(0, buttons, 3).reduce((a, b) { return a  + b; });
}

Set<int> _go(int num, List<String> buttons, int pos) {
  if (pos == 0) return { num };

  Set<int> results = {};
  for (int i = 0; i < buttons.length; i++) {
    results.addAll(_go(_solve(num, buttons[i].substring(1, buttons[i].length - 1)), buttons, pos - 1));
  }

  return results;
}

int _solve(int num, String button) {
  if (button == "bksp") {                       // [bksp]
    return num >= 10 ? int.parse("$num".substring(0, "$num".length - 1)) : 0;
  } else if (button == "oct") {                 // [oct]
    return int.parse(num.toRadixString(8));
  } else if (int.tryParse(button) != null) {    // [N]
    return int.parse("$num$button");
  } else if (button.startsWith("*")) {          // [*N]
    return num * int.parse(button.split("*")[1]);
  } else if (button.startsWith("/")) {          // [/N]
    return num ~/ int.parse(button.split("/")[1]);
  } else if (button.split("->").length == 2) {  // [A->B]
    var toReplace = button.split("->");
    return int.parse("$num".replaceAll(toReplace[0], toReplace[1]));
  } else {
    throw FormatException("Unknown button: [$button]");
  }
}

int _day05_2(List<String> buttons) {
  _go2(0, buttons);
  return part2Results.reduce((a, b) { return a  + b; });
}

void _go2(int num, List<String> buttons) {
  for (int i = 0; i < buttons.length; i++) {
    var result = _solve2(num, buttons[i].substring(1, buttons[i].length - 1));
    if (result == num) {
      part2Results.add(result);
    } else if (!part2Results.contains(result)) {
      part2Results.add(result);
      _go2(result, buttons);
    }
  }

}

int _solve2(int num, String button) {
  int result;
  if (button == "bksp") {                       // [bksp]
    result = num >= 10 ? int.parse("$num".substring(0, "$num".length - 1)) : 0;
  } else if (button == "oct") {                 // [oct]
    result = int.parse(num.toRadixString(8));
  } else if (int.tryParse(button) != null) {    // [N]
    result = int.parse("$num$button");
  } else if (button.startsWith("*")) {          // [*N]
    result = num * int.parse(button.split("*")[1]);
  } else if (button.startsWith("/")) {          // [/N]
    result = num ~/ int.parse(button.split("/")[1]);
  } else if (button.split("->").length == 2) {  // [A->B]
    var toReplace = button.split("->");
    result = int.parse("$num".replaceAll(toReplace[0], toReplace[1]));
  } else {
    throw FormatException("Unknown button: [$button]");
  }

  return result > 9999 ? num : result;
}

void day05(List<String> lines) {
  print("Day 05:");
  print("  Part 1: ${_day05_1(lines[0].split(" "))}");
  print("  Part 2: ${_day05_2(lines[0].split(" "))}");
}