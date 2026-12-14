# @param {Integer[]} nums
# @return {Boolean}
def can_jump(numbers)
  farthest_index = 0
  last_index = numbers.length - 1

  numbers.each_with_index do |number, current_index|
    return false if current_index > farthest_index

    next_index = current_index + number

    farthest_index = next_index if next_index > farthest_index

    return true if farthest_index >= last_index
  end

end




