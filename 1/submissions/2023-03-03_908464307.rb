# @param {Integer[]} nums
# @param {Integer} target
# @return {Integer[]}
def two_sum(nums, target)
    index = 0 
    _nums = []
    nums.each_with_index do |num, original_index|
        _nums.push [num,original_index]
    end

    
    _nums.sort! { |a,b| a.first <=> b.first }.reverse!
    _nums.each do |num, original_index|
        _nums.each do |_num, _original_index|
            if num + _num == target && original_index != _original_index
                return [original_index, _original_index]
            end
        end
    end
end
