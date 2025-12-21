# @param {String} s
# @return {Integer}
# Scan the string summing the value of the roman numbers detecting subtractors to determine value.
# to detect the value of the roman number assume direct conversion if the next letter is the same as this one.
# if is not first determine if the next letter is a subtractor by checking f next next letter value is higher than the possible subtractor
  # if it's a subtractor
    # sum the current and considered it checked
    # sum the next as a subtractor
      # to determine the value of the subtract subtract the direct conversion of if and the next letter
      # and consider the subtractor checked, move the pointer 
# if the next letter is not a subtractor sum the current letter value directly
# if no next letter, direct_conversion of the current

def roman_to_int(roman)
  # "Roman numeral": [value, position]
  values = {
    "I" => 1,
    "V" => 5,
    "X" => 10,
    "L" => 50,
    "C" => 100,
    "D" => 500,
    "M" => 1000,
  }
  
  roman = roman.to_s.split('')

  pointer = 0
  roman_size = roman.size

  result = 0
  while true do

    letter = roman[pointer]
    letter_value = values[letter]

    next_letter_index = pointer + 1
    next_letter = roman.fetch(next_letter_index, nil)
    next_letter_value = next_letter ? values[next_letter] : 0

    letter_is_subtractor = letter_value < next_letter_value
  
    if letter_is_subtractor
      result += (next_letter_value - letter_value)
      pointer += 2
    else
      result += letter_value
      pointer += 1
    end

    if pointer >= roman_size
      break
    end
  end

  result
end

def test
  test_cases = {
    "XC" => 90,
    "MCMXCIV" => 1994,
    "XXXIX" => 39,
    "CCXLVI" => 246,
    "DCCLXXXIX" => 789,
    "MMCDXXI" => 2421,
    "I" => 1,
    "V" => 5,
    "X" => 10,
    "L" => 50,
    "C" => 100,
    "D" => 500,
    "M" => 1000,
  }

  test_cases.each do |input, output|
    result = roman_to_int(input)
    if output != result
      return print("Test case '#{input}' failed. expected #{output} got: #{result}")
    end
  end
end

test
