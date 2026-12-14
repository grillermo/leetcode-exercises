function twoSum(nums: number[], target: number): number[] {
    let result = []

    nums.forEach((number_a, index_a) => {
        if (result.length > 0) {
            return
        }

        nums.forEach((number_b, index_b) => {
            if(index_a == index_b) {
                return
            }

            if(number_a + number_b === target) {
                result = [index_a, index_b]
            }
        })
    })

    return result
};
