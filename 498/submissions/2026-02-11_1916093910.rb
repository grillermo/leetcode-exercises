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
