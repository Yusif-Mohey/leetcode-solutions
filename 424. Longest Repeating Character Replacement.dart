import 'dart:math';

class Solution {
  int characterReplacement(String s, int k) {
    int longestStr = 0, res = 0, l = 0;
    var freqs = {};
    for (int r = 0; r < s.length; r++) {
      freqs.update(s[r], (value) => value + 1, ifAbsent: () => 1);
      longestStr = max(freqs[s[r]], longestStr);
      while ((r - l + 1) - longestStr > k) {
        freqs.update(s[l], (value) => value - 1);
        l++;
      }
      res = max(res, r - l + 1);
    }
    return res;
  }
}

void main(List<String> args) {
  // String s = "ABAB";
  // int k = 2; // 4

  String s = "AABABBA";
  int k = 1; // 4
  print(Solution().characterReplacement(s, k));
}
