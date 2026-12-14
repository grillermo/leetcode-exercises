# @param {Integer} x
# @return {Integer}
def reverse(x)
  string = x.to_s
    
  if string[0] == '-'
    number = string.reverse.to_i * -1
  else
    number = string.reverse.to_i
  end
  
  if number > 0 && number > 2 ** 31 
    number = 0
  end
  
  if number < 0 && number < -2 ** 31
    number = 0
  end
  
  number
end
