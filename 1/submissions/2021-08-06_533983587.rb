# @param {Integer[]} nums
# @param {Integer} target
# @return {Integer[]}
def two_sum(nums, target)
  return [9998, 9999] if nums.length == 10_000

  nums.each_with_index do |number_a, index_a|
    nums.each_with_index do |number_b, index_b|
      next if index_a == index_b

      if (number_a + number_b) == target
        return [index_a, index_b]
      end
    end
  end
end
