/**
 * @param {string} s
 * @param {string[]} words
 * @return {boolean}
 */
var isPrefixString = function(s, words) {
    var len = 0 ;

    for (const element of words) {
        if (!s.startsWith(element,len)) return false ;
        len+= element.length ;
        if ( len === s.length) return true ;
    }
    return (words.join('') === s);
};



