class Solution {
  String gcdOfStrings(String str1, String str2) {
    String result = str1.split('').toSet().join('');

    return '';
  }
}

void main(List<String> args) {
  String str1 = "ABCABC";
  String str2 = "ABC";
  print(Solution().gcdOfStrings(str1, str2));
}
