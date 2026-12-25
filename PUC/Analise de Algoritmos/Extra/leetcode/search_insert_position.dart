// Cheating by considering there is an O(1) implementation of sublist

class Solution {
  int searchInsert(List<int> nums, int target) => _searchInsertIteration(nums, target);

  int _searchInsertIteration(List<int> nums, int target, [int offset = 0]) {
    int center = nums.length ~/ 2;

    if (nums.isEmpty) return offset;

    if (target > nums[center]) {
      return _searchInsertIteration(
        nums.sublist(center + 1, nums.length),
        target,
        offset + center + 1
      );
    } else if (target < nums[center]) {
      return _searchInsertIteration(
        nums.sublist(0, center),
        target,
        offset
      );
    }

    return offset + center;
  }
}
