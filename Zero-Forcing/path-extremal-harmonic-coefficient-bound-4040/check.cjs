"use strict";
const assert=require("node:assert/strict");
for(let k=4n;k<=100n;k++){
 assert(7n**(k-1n)>=k**3n);
 assert(7n**(k-2n)>=4n*k+10n);
 assert(7n**(k-1n)>=4n*k+1n);
}
console.log("harmonic threshold integer guards passed");
