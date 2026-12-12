"use strict";
let tested=0,min=Infinity;
for(let i=0;i<=7;i++)for(let j=0;j<=7;j++){
  const k=8-i-j;if(k<0||k>8)continue;
  const factors=[14+3*i,14+3*j,16+3*k];
  const lower=factors.reduce((s,a)=>s+Math.ceil(5*a/19),0);
  tested++;min=Math.min(min,lower);
}
if(tested!==43||min!==19)throw Error("rounding receipt");
console.log(tested,min);
