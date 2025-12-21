# @param {String} s
# @return {Boolean}
# Iterate on the string from left to right
# The string should begin with pure open parens.
# As soon as a closing parens is seeing, pop out the last open paren and if it matches, drop the last open paren. If it doesn't match the string is invalid
def is_valid(string)
    opening_parens = []
    parens_types = {
        '(' => 'opening',
        '[' => 'opening',
        '{' => 'opening',
        ')' => 'closing',
        ']' => 'closing',
        '}' => 'closing'
    }
    matches = {
        ')' => '(',
        ']' => '[',
        '}' => '{',
    }
    already_found_closing_paren = false

    string.split('').each do |paren|
        type_of_paren = parens_types[paren]
        last_seeing_paren = opening_parens.last

        is_closing_paren = type_of_paren == 'closing'

        if is_closing_paren
          already_found_closing_paren = true

          paren_matches_last_open_paren = matches[paren] == last_seeing_paren
          if paren_matches_last_open_paren
            opening_parens.pop
          else
              return false
          end
        else
          opening_parens << paren
        end
    end

    already_found_closing_paren && opening_parens.size == 0
end


def test
  test_cases = {
    "([])": true,
    "(]": false,
    "()": true,
    "()[]{}": true,
    "([)]": false,
    "([]){": false,
  }

  test_cases.each do |input, output|
    result = is_valid(input.to_s)
    if output != result
      return print("Test case '#{input}' failed. expected #{output} got: #{result}")
    end
  end
end

test
