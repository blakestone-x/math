"use strict";
const assert = require("node:assert/strict");
const n=6, coeff=new Map();
const key=(a,b,c,d)=>[a,b,c,d].sort((x,y)=>x-y).join("");
const add=(k,c)=>coeff.set(k,(coeff.get(k)??0)+c);
for(let a=0;a<n;a++) for(let b=0;b<n;b++) for(let c=0;c<n;c++) for(let d=0;d<n;d++){
 // 16× excess: 3 S^4 + 40 sum x_i^4 - 32 S sum x_i^3 - 192 e_4(x).
 const w=3+(a===b&&b===c&&c===d?40:0)-(a===b&&b===c?32:0)-(a<b&&b<c&&c<d?192:0);
 for(let i=0;i<=a;i++)for(let j=0;j<=b;j++)for(let k=0;k<=c;k++)for(let l=0;l<=d;l++)add(key(i,j,k,l),w);
}
assert.equal(coeff.size,126);
assert.deepEqual([...coeff].filter(([,v])=>v<0).sort(),[["0455",-48],["0555",-56],["1455",-24],["1555",-36],["2555",-16]]);
for(const [k,v] of [["0055",216],["1155",114],["2255",48],["4455",24],["5555",11]])assert.equal(coeff.get(k),v);
for(let i=0;i<4;i++)assert(coeff.get(key(i,i,i,i))>0);
// Exact checks for both square-completion costs.
assert(56**2*320*192+36**2*600*192+16**2*600*320<11*600*320*192);
assert(48**2*136+24**2*264<24*264*136);
console.log("Checked all 126 coefficients and both exact square-completion inequalities.");
