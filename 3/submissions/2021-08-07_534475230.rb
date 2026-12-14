# @param {String} s
# @return {Integer}
def length_of_longest_substring(string)
    winner = 0
    longest_string = []
  
    string.split('').each do |char|
      index_of_repeating_char = longest_string.find_index(char)
    
      # When a char is repeated remove it and all chars behind it from the longest string
      if index_of_repeating_char
        longest_string = longest_string[index_of_repeating_char + 1..-1]
      end      
      longest_string.push(char)
      
      
      if winner < longest_string.count
        winner = longest_string.count
      end
    end
  
    winner
end
