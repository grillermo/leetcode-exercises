# @param {Integer[][]} mat
# @return {Integer[]}
#

require 'debug'

def go_down(row, col)
  [row + 1, col]
end

def go_right(row, col)
  [row, col + 1]
end

def go_left(row, col)
  [row, col - 1]
end

def go_up(row, col)
  [row - 1, col]
end

def go_up_right(row, col)
  row, col = go_up(row, col)
  go_right(row, col)
end

def go_down_left(row, col)
  row, col = go_down(row, col)
  go_left(row, col)
end

def out_of_boundaries?(mat, row, col)
  row < 0 || col < 0 || (row + 1) > mat.length || (col + 1) > mat.length
end

# @param {Integer[][]} mat
# @return {Integer[]}
def find_diagonal_order(mat)
  return [] if mat.empty? || mat[0].empty?

  m = mat.length
  n = mat[0].length
  
  result = []
  row, col = 0, 0
  
  # direction: 1 for Up-Right, -1 for Down-Left
  direction = 1 

  (m * n).times do
    result << mat[row][col]

    if direction == 1
      # --- Moving Up-Right ---
      if col == n - 1
        # Hit right wall: Move down, flip direction
        row += 1
        direction = -1
      elsif row == 0
        # Hit top wall: Move right, flip direction
        col += 1
        direction = -1
      else
        # Normal move
        row -= 1
        col += 1
      end
    else
      # --- Moving Down-Left ---
      if row == m - 1
        # Hit bottom wall: Move right, flip direction
        col += 1
        direction = 1
      elsif col == 0
        # Hit left wall: Move down, flip direction
        row += 1
        direction = 1
      else
        # Normal move
        row += 1
        col -= 1
      end
    end
  end

  result
end

def test
  test_cases = [
    {
      input: [[1,2,3],[4,5,6],[7,8,9]],
      output: [1,2,4,7,5,3,6,8,9]
    },
    {
      input: [[1,2],[3,4]],
      output: [1,2,3,4]
    },
    {
      input: [[3],[2]],
      output: [3,2]
    },
    {
      input: [[2,5],[8,4],[0,-1]],
      output: [2,5,8,0,4,-1]
    },
    {
      input: [[2,5,8],[4,0,-1]],
      output: [2,5,4,0,8,-1]
    },
  ]

  failed = 0
  test_cases.each do |test_case|
    input = test_case[:input]
    output = test_case[:output]

    result = find_diagonal_order(input)
    if output != result
      failed += 1
      return print("Test case '#{input}' failed. expected #{output} got: #{result}")
    end
  end

  if failed == 0
    puts "All test cases succeeded"
  end
end

test
