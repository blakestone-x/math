'use strict';
// Exact population test for <=2 root colors in a hypothetical 17-point split grid.
const assert=require('node:assert/strict'),n=17;
function rows(maxAxis,minRoot,maxRoot){
 const plans=[];
 for(let t=0;t<=Math.floor(2*maxRoot/n);++t){
  for(let A=n-maxAxis-t;A<=maxAxis;A++)for(let B=A;B<=maxAxis;B++){
   const C=n-t-A-B;
   if(C<=0||A+C>maxAxis||B+C>maxAxis)continue;
   const forced=A*B+t*C;
   if(forced>maxRoot)continue;
   plans.push({A,B,C,t,forced,minRoot,maxRoot});
  }
 }
 return plans;
}
// If only one root color is present, t<=2 and every candidate
// necessarily has a monochromatic K_{2,3} among the shoulders.
const one=rows(13,4,24);
assert(one.every(({A,B,t})=>A>=2&&B>=3&&t<2));
// For exactly two root colors including the diameter, use
// K45 square-free, K29 any two-color, and K82 for {r,diameter}.
const two=rows(12,22,28);
const last=two.filter(({A,B,C,t})=>!(A>=4&&B>=5)&&!(A>=2&&B>=8)&&!(Math.min(C,t)>=2&&Math.max(C,t)>=8));
assert.deepEqual(last,[{A:4,B:4,C:8,t:1,forced:24,minRoot:22,maxRoot:28}]);
console.log(JSON.stringify({oneBeforeK23:one.length,oneAfterK23:0,twoBeforeCrossCaps:two.length,twoAfterCrossCaps:last,twoAfterK44:0}));
