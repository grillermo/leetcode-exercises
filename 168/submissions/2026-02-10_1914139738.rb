# @param {Integer} column_number
# @return {String}
def convert_to_title(column_number)
  result = ""

  while column_number > 0
    # Subtract 1 to adjust for 1-based indexing (A=1 becomes 0)
    column_number -= 1
    
    # Calculate the character: 
    # 'A'.ord is 65. We add the remainder to find the correct ASCII value.
    char_code = (column_number % 26) + 'A'.ord
    
    # Append the character to the string
    result << char_code.chr
    
    # Move to the next digit
    column_number /= 26
  end

  # The loop builds the string backwards (Least Significant Digit first),
  # so we reverse it at the end.
  return result.reverse
end
