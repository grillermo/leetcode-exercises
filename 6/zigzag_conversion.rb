# @param {String} s
# @param {Integer} num_rows
# @return {String}
def convert(s, num_rows)
  # Edge case: If there is only 1 row or the rows exceed the string length,
  # the zigzag pattern is just the string itself.
  return s if num_rows == 1 || num_rows >= s.length

  # Initialize an array of empty strings to store characters for each row.
  # Note: Use the block syntax { "" } to ensure each element is a unique string object.
  rows = Array.new(num_rows) { "" }
  
  current_row = 0
  step = 0

  s.each_char do |char|
    rows[current_row] << char

    # Change direction if we hit the top or bottom row
    if current_row == 0
      step = 1  # Move down
    elsif current_row == num_rows - 1
      step = -1 # Move up
    end

    current_row += step
  end
  p rows

  # Join all rows to form the final string
  rows.join
end

puts convert('PAYPALISHIRING', 4)
