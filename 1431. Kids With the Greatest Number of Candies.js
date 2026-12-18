/**
 * @param {number[]} candies
 * @param {number} extraCandies
 * @return {boolean[]}
 */
var kidsWithCandies = function (candies, extraCandies) {
    const maxCandy = Math.max(...candies);
    return candies.map((currentCandyValue)=>currentCandyValue + extraCandies >= maxCandy );
};

// const candies = [2, 3, 5, 1, 3];
// const extraCandies = 3;

console.log(kidsWithCandies(candies,extraCandies));