class Solution {
  String removeDuplicates(String s) {
    List<String> outputStack = [];
    for (var i = 0; i < s.length; i++) {
      if (outputStack.isNotEmpty && s[i] == outputStack.last)
        outputStack.removeLast();
      else
        outputStack.add(s[i]);
    }
    return outputStack.join();
  }
}

void main(List<String> args) {
  // String s = "abbaca";
  // String s = "azxxzy";
  String s = "aababaab"; // ba
  print(Solution().removeDuplicates(s));
}
