/**
 * @param {number[]} bulbs
 * @return {number[]}
 */
var toggleLightBulbs = function(bulbs) {
    let compareREsults = new Array(101).fill(true), result = [] ;
    for (const element of bulbs) 
        compareREsults[element] = !compareREsults[element];
    for (let i = 1; i <= 100; i++) {
        if (!compareREsults[i]) {
            result.push(i);
        }
    }
    return result;
};

console.log(toggleLightBulbs([10,30,20,10])); // [20 ,30]

console.log(toggleLightBulbs([100 ,100])); // []