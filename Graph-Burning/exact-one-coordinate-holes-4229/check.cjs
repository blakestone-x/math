'use strict';
const assert=require('node:assert/strict');
let profiles=0;
for(let a=-6n;a<=6n;a++)if(a)for(let x=-9n;x<=9n;x++)for(let b=-7n;b<=7n;b++)for(let u=-5n;u<=5n;u++)for(let j=0n;j<=4n;j++){
 const shift=123n,def=3n, prefA=j*(a-1n),prefB=2n*j+b;
 const K=a*x+b+u,pref=prefA*x+prefB;
 const exact=(2n*shift-1n)*K+(K+j)*(K+j+1n)-2n*pref+2n*def;
 const gSlope=2n*x-7n,gBias=exact-gSlope*x, k0=b+u;
 const A=a*a,B=a*(2n*shift-1n+2n*(k0+j)+1n)-2n*prefA-gSlope;
 const C=(2n*shift-1n)*k0+(k0+j)*(k0+j+1n)-2n*prefB+2n*def-gBias;
 assert(A>0n&&A*x*x+B*x+C===0n&&B*B-4n*A*C===(2n*A*x+B)**2n);
 profiles++;
}
console.log({profiles});