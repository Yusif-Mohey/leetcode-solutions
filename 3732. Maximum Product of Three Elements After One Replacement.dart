import 'dart:math';

class Solution {
  int maxProduct(List<int> nums) {
    int maxxNumber = 0, secondMaxNumber = 0;
    int mul = pow(10, 5) as int;
    for (var i in nums) {
      int temp = i.abs();
      if (temp > maxxNumber) {
        secondMaxNumber = maxxNumber;
        maxxNumber = temp;
      } else if (temp > secondMaxNumber) {
        secondMaxNumber = temp;
      }
    }
    return maxxNumber * secondMaxNumber * mul;
  }
}

void main(List<String> args) {
  // List<int> nums = <int>[-5, 7, 0];
  List<int> nums = <int>[-4, -2, -1, -3];
  // List<int> nums = <int>[-4, -2, -1, -3];
  // List<int> nums = <int>[0, 10, 0];
  print(Solution().maxProduct(nums));
}
