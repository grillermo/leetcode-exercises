# @param {Integer[]} nums
# @return {Boolean}
def can_jump(nums)
  farthest = 0

  (0...nums.size).each do |i|
    return false if i > farthest

    current  = i + nums[i]
    farthest = current if current > farthest

    return true if farthest >= nums.size - 1
  end

end




