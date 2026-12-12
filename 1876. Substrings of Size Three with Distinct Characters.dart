class Solution {
  int countGoodSubstrings(String s) {
    int resultCounter = 0;
    for (
      int firstCharIndex = 0;
      firstCharIndex < s.length - 2;
      firstCharIndex++
    ) {
      int secondCharIndex = firstCharIndex + 1,
          thirdCharIndex = firstCharIndex + 2;
      if (s[firstCharIndex] != s[secondCharIndex] &&
          s[thirdCharIndex] != s[secondCharIndex] &&
          s[firstCharIndex] != s[thirdCharIndex]) {
        resultCounter++;
      }
    }
    return resultCounter;
  }
}

void main(List<String> args) {
  // String s = "xyzzaz";
  String s = "aababcabc";
  print(Solution().countGoodSubstrings(s));
}

/**
  * leetcode Solution
  class Solution {
  int countGoodSubstrings(String s) {
      int numOfStringOfDistincitChars = 0;

  for (int i = 0; i <= s.length - 3; i++) {
    String currentString = s.substring(i, i + 3);
    Set<String> setOfChars = currentString.split("").toSet();
    if (setOfChars.length == 3) {
      numOfStringOfDistincitChars++;
    }
  }

  return (numOfStringOfDistincitChars);

  }
} 
  */
