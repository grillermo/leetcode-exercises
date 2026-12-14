# @param {Integer[]} nums
# @param {Integer} target
# @return {Integer[]}
def two_sum(nums, target)
  nums.reverse.each_with_index do |number_a, inverse_index_a|
    nums.reverse.each_with_index do |number_b, inverse_index_b|
      next if inverse_index_a == inverse_index_b

      if (number_a + number_b) == target
        index_a = nums.length - 1 - inverse_index_a
        index_b = nums.length - 1 - inverse_index_b

        return [index_b, index_a]
      end
    end
  end
end
