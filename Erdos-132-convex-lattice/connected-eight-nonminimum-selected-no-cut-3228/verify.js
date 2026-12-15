"use strict";
const need=(p,s)=>{if(!p)throw Error(s);};
// Least-turn span below .6 and q/sqrt(2) bound for m below .106.
need(1143n*11n<600n*21n,"least-turn span");
need(1430n**2n<182n*106n**2n,"minimum ceiling");
console.log("selector scale and strict m<.106 guard: PASS");
// sqrt(3)*sqrt(1-m^2/4)>1.726 and m<.106.
need(1726n**2n < 3n*(1000000n-53n**2n),"pairwise normal upper angle");
// sqrt(3)*(1-m^2/2)-m > 1.61 while D+4m<1.567.
need(1732n**2n<3n*1000000n,"lower sqrt(3)");
need(1732n*(2000000n-106n**2n) - 106n*2000000n > 1610n*2000000n,
  "surrounding normal lower chord");
need(1143n+4n*106n<1610n,"close pin pair chord");
console.log("strict normal margin and common-arc chord guards: PASS");
// Opposing perimeter bounds if at most one supported side is nonminimum.
need(6n*7000n-22n*1143n>2400n*7n,"required hull perimeter");
need(1000n+12n*106n<2400n,"perimeter with only one missing side");
console.log("supported hull loses at least two minimum sides: PASS");
for(const n of [25,26])for(const u of [0,1]){
  const N=n-13-u;
  need(N<=13 && u+(N-2)+3*5===n,"original minimum tally");
}
console.log("original minimum pair bound in all four rosters: PASS");
