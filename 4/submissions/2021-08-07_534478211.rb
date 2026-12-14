# @param {Integer[]} nums1
# @param {Integer[]} nums2
# @return {Float}
def find_median_sorted_arrays(nums1, nums2)
  array = nums1 + nums2
  
  array.sort!
  
  is_even = array.length % 2 == 0
  
  median_index = array.length / 2
  
  puts "array: #{array} median_index #{median_index}, even #{is_even}"

  if is_even  
    median = (array[median_index - 1] + array[median_index]) / 2.0
  else
    median = array[median_index]
  end
  
  median
end
