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

