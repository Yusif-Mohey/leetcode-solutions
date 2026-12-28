/**
 * @param {number[]} lights
 * @return {number}
 */
var minLights = function (lights) {
       const n = lights.length;
       const diff = new Int32Array(n + 1);

       for (let i = 0; i < n; i++) {
              if (lights[i] > 0) {
                     const left = Math.max(0, i - lights[i]);
                     const right = Math.min(n - 1, i + lights[i]);
                     diff[left] += 1;
                     diff[right + 1] -= 1;
              }
       }
       let activeLights = 0;
       let darkSegment = 0;
       let addedLights = 0;

       for (let i = 0; i < n; i++) {
              activeLights += diff[i];

              if (activeLights === 0) {
                     darkSegment++;
              } else if (darkSegment > 0) {
                     addedLights += Math.ceil(darkSegment / 3);
                     darkSegment = 0;
              }
       }
       if (darkSegment > 0) {
              addedLights += Math.ceil(darkSegment / 3);
       }

       return addedLights;
};

// const lights = [0, 0, 0, 0];
const lights = [0, 0, 0, 2, 0];
console.log(minLights(lights));