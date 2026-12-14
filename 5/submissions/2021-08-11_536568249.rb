def is_palindrome?(string)
  return true if string.length <= 1

  return string == string.reverse
end


$debug = false
def longest_palindrome(string)
  return '' if string.length < 1 
  
  start = 0
  ending = 0
  
  string.length.times do |i|
    len1 = expand_around_center(string, i, i)
    len2 = expand_around_center(string, i, i + 1)
    
    len = [len1, len2].max
    
    if (len > ending - start) 
      start = i - (len - 1) / 2
      ending = i + len / 2;
    end
  end
  
  string[start..ending]
end

def expand_around_center(string, left, right)
  l = left
  r = right
  
  while((l >= 0 && r < string.length) && string[l] == string[r]) do
    l -= 1
    r += 1
  end
    
  r - l - 1
end
