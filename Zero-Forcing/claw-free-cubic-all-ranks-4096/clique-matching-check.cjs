"use strict";
const assert=require("node:assert/strict");
function C(n,k){if(k<0||k>n)return 0n;let c=1n;for(let j=1;j<=k;j++)c=c*BigInt(n-j+1)/BigInt(j);return c;}
function moore(g){if(g===2)return 2;if(g%2===1)return 3*2**((g-1)/2)-2;return 2*(2**(g/2)-1);}
let pairs=0;
for(let n=6;n<120;n++)for(let g=2;3*moore(g)<=n;g++)for(let k=0;k<2*g&&2*k<=n;k++){
 const m=Math.floor(n/2),t=n===7?4:Math.floor(3*n/4);
 const a=2n**BigInt(k)*C(m,k);
 const loss=k<3?0n:BigInt(t)*2n**BigInt(k-3)*C(m-3,k-3);
 assert(a-loss>=C(n-k,k),`${n},${g},${k}`);pairs++;
}
assert.equal(pairs,4992);
for(let g of [7,8]){
 const m=moore(g),k=2*g-1;
 assert(5*k<=3*m && k*k<=9*m);
}
assert(5*11<=120 && 11*11<=3*120);
assert(30*50<37*41);
assert(48+72+54+27>4*48);
console.log(`Checked ${pairs} exact finite rank bounds.`);
