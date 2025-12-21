# @param {Integer} n
# @return {Integer}
def count_triples(c)
    count = 0
    c.times do |x|
        c.times do |y|
            if x**2 + y**2 == c**2
                if x != y
                    puts "x: #{x} and y #{y}"                    
                    count += 2
                else
                    count += 1
                end
            end
        end
    end
    count 
end

def test
	test_cases = {
		input: 5,
		expected: 2,
	}
	result = count_triples(
	
	
end
