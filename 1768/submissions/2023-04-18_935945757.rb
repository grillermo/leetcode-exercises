# @param {String} word1
# @param {String} word2
# @return {String}
def merge_alternately(word1, word2)
    word = ''
    max = [word1.length, word2.length].max
    word1arr = word1.split('')
    word2arr = word2.split('')

    max.times.each_with_index do |i|
        one = word1arr[i]
        two = word2arr[i]

        word += one if one
        word += two if two
    end

    word 
end
