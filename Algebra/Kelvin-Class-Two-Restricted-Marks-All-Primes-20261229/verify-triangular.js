"use strict";
const assert=require("node:assert/strict");
function vectors(p,r){let out=[];for(let n=0;n<p**r;n++){let v=[],q=n;for(let j=0;j<r;j++){v.push(q%p);q=Math.floor(q/p)}out.push(v)}return out}
function inv(a,p){for(let i=1;i<p;i++)if((a*i)%p===1)return i;throw Error('inverse')}
let forms=0,kerChecks=0;
for(let p of [2,3,5])for(let r=2;r<=4;r++){
 const D=vectors(p,r);
 for(let lam of D){const j=lam.findIndex(x=>x);if(j<0)continue;let B=Array.from({length:r},()=>Array(r).fill(0));for(let l=j;l<r;l++)B[j][l]=inv(lam[j],p)*lam[l]%p;
 assert.equal(B.reduce((s,v,i)=>s+v[i],0)%p,1);
 for(let i=0;i<r;i++)for(let z=0;z<i;z++)assert.equal(B[i][z],0);
 forms++;
 for(let h of D){if(lam.reduce((s,x,i)=>s+x*h[i],0)%p===0){for(let row of B)assert.equal(row.reduce((s,x,i)=>s+x*h[i],0)%p,0);kerChecks++;}}
 }
}
console.log(JSON.stringify({forms,kerChecks,failures:0}));
