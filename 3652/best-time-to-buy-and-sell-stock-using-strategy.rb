# @param {Integer[]} prices
# @param {Integer[]} strategy
# @param {Integer} k
# @return {Integer}
# [1,[2,3,4,5],6,7] 
# [1,2,3,[4,5,6,7]] 
# [[1,2,3,4],5,6,7] 
# k = 4

# Find all the arrays of strategies that we can modify
# and then apply the valid modifications on each
# Possible modifications to apply to strategy
def get_other_strategies(strategy, max_modification_length)
  max_starting_index = strategy.length - max_modification_length

  other_unmodified_strategies = max_starting_index.times.map do |i|
    strategy[i, i + k]
  end
end

def possible_modifications(strategies, max_modification_length)
  max_starting_index = strategy.length - max_modification_length

  max_starting_index.times.map do |i|
    strategy[i, i + k]
  end
end

def test_other_possible_modifications()
  test_cases = [
    {strategy: [-1,0,1], k: 2, output: [[0,1,1], []},
    {strategy: [1,1,0], k: 2, output: 9},
  ]

  test_cases.each do |test_case|
    test_case => {prices:, strategy:, k:, output:}
  
    result = max_profit(prices, strategy, k)
    if output != result
      return print("Test case '#{test_case}' failed. expected #{output} got: #{result}")
    end
  end
end

def max_profit(prices, strategy, k)
  other_strategies = get_other_strategies(strategy,k)
end

def test
  test_cases = [
    {prices: [4,2,8], strategy: [-1,0,1], k: 2, output: 10},
    {prices: [5,4,3], strategy: [1,1,0], k: 2, output: 9},
  ]

  test_cases.each do |test_case|
    test_case => {prices:, strategy:, k:, output:}
  
    result = max_profit(prices, strategy, k)
    if output != result
      return print("Test case '#{test_case}' failed. expected #{output} got: #{result}")
    end
  end
end


# test
