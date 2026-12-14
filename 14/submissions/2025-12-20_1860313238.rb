# @param {String[]} strs
# @return {String}
def longest_common_prefix(strs)
    common_prefixes = {}


    strs.each do |string|
        string.size.times do |i|
            prefix = string[0..i]
            if common_prefixes.include?(prefix)
                common_prefixes[prefix] += 1
            else
                common_prefixes[prefix] = 1
            end
        end
    end
    
    common_prefixes.select! { |prefix, count| count == strs.size }
    
    longest = common_prefixes.max { |a,b| a.first <=> b.first }

    longest ? longest.first : ''
end
