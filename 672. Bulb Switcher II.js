/**
 * @param {number} n
 * @param {number} presses
 * @return {number}
 */
var flipLights = function(n, presses) {
    if (presses == 0) {
        return 1
    } else if (n == 1 ) {
        return 2
    }else if (n == 2){
        return presses == 1 ? 3 : 4
    }else if (presses == 1 ) {
        return 4;
    }else if (presses == 2){
        return 7
    }
    else {
        return 8    
    }    
};
console.log(flipLights(1,1))
console.log(flipLights(2,1))
console.log(flipLights(3,1))